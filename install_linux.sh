#!/usr/bin/env bash
set -euo pipefail

TITLE_ID_UPPER="0100AD80208A8000"
TITLE_ID_LOWER="0100ad80208a8000"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_MODS_DIR="${SCRIPT_DIR}/mods/${TITLE_ID_UPPER}"

usage() {
  cat <<'EOF'
Usage: ./install_linux.sh [--target <emulator_dir>] [--help]

Auto-detects Ryubing / Ryujinx and Eden / Citron / Sudachi directories on Linux
and installs the 60FPS_Mod (enabled by default) and 120FPS_Mod (disabled by default).

Options:
  --target <dir>   Install into a specific emulator config/data directory.
  -h, --help       Show this help message.
EOF
}

TARGET_OVERRIDE=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      if [[ $# -lt 2 ]]; then
        echo "Error: --target requires a directory argument." >&2
        exit 1
      fi
      TARGET_OVERRIDE="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ ! -d "${SRC_MODS_DIR}/60FPS_Mod" || ! -d "${SRC_MODS_DIR}/120FPS_Mod" ]]; then
  echo "Error: Source mod folders not found under ${SRC_MODS_DIR}" >&2
  exit 1
fi

install_ryubing() {
  local base_dir="$1"
  local tid_dir="${TITLE_ID_LOWER}"
  if [[ -d "${base_dir}/mods/contents/${TITLE_ID_UPPER}" && ! -d "${base_dir}/mods/contents/${TITLE_ID_LOWER}" ]]; then
    tid_dir="${TITLE_ID_UPPER}"
  fi

  local dest_mods="${base_dir}/mods/contents/${tid_dir}"
  local games_dir="${base_dir}/games/${tid_dir}"
  local mods_json="${games_dir}/mods.json"

  mkdir -p "${dest_mods}" "${games_dir}"
  rm -rf "${dest_mods}/60FPS_Mod" "${dest_mods}/120FPS_Mod"
  cp -a "${SRC_MODS_DIR}/60FPS_Mod" "${dest_mods}/60FPS_Mod"
  cp -a "${SRC_MODS_DIR}/120FPS_Mod" "${dest_mods}/120FPS_Mod"

  if command -v python3 >/dev/null 2>&1; then
    python3 - "${mods_json}" "${dest_mods}" <<'PY'
import json, os, sys

mods_json, dest_mods = sys.argv[1], sys.argv[2]
p60 = os.path.join(dest_mods, "60FPS_Mod")
p120 = os.path.join(dest_mods, "120FPS_Mod")

data = {"mods": []}
if os.path.isfile(mods_json):
    try:
        with open(mods_json, "r", encoding="utf-8") as f:
            loaded = json.load(f)
            if isinstance(loaded, dict) and isinstance(loaded.get("mods"), list):
                data = loaded
    except Exception:
        data = {"mods": []}

filtered = [
    m for m in data["mods"]
    if m.get("path") not in (p60, p120) and m.get("name") not in ("60FPS_Mod", "120FPS_Mod")
]
filtered.insert(0, {"name": "120FPS_Mod", "path": p120, "enabled": False})
filtered.insert(0, {"name": "60FPS_Mod", "path": p60, "enabled": True})
data["mods"] = filtered

with open(mods_json, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY
  else
    cat > "${mods_json}" <<EOF
{
  "mods": [
    {
      "name": "60FPS_Mod",
      "path": "${dest_mods}/60FPS_Mod",
      "enabled": true
    },
    {
      "name": "120FPS_Mod",
      "path": "${dest_mods}/120FPS_Mod",
      "enabled": false
    }
  ]
}
EOF
  fi

  echo "[OK] Installed to Ryubing/Ryujinx: ${dest_mods}"
  echo "     60FPS_Mod = enabled, 120FPS_Mod = disabled (${mods_json})"
}

install_yuzu_family() {
  local label="$1"
  local base_dir="$2"
  local dest_load="${base_dir}/load/${TITLE_ID_UPPER}"

  mkdir -p "${dest_load}"
  rm -rf "${dest_load}/60FPS_Mod" "${dest_load}/120FPS_Mod"
  cp -a "${SRC_MODS_DIR}/60FPS_Mod" "${dest_load}/60FPS_Mod"
  cp -a "${SRC_MODS_DIR}/120FPS_Mod" "${dest_load}/120FPS_Mod"

  echo "[OK] Installed to ${label}: ${dest_load}"
  echo "     Open game Properties -> Add-Ons and enable ONLY ONE of 60FPS_Mod or 120FPS_Mod."
}

installed_count=0

if [[ -n "${TARGET_OVERRIDE}" ]]; then
  if [[ ! -d "${TARGET_OVERRIDE}" ]]; then
    echo "Error: Target directory does not exist: ${TARGET_OVERRIDE}" >&2
    exit 1
  fi
  if [[ -f "${TARGET_OVERRIDE}/Config.json" || -d "${TARGET_OVERRIDE}/mods" || "${TARGET_OVERRIDE,,}" == *ryujinx* || "${TARGET_OVERRIDE,,}" == *ryubing* ]]; then
    install_ryubing "${TARGET_OVERRIDE}"
  else
    install_yuzu_family "Custom Target" "${TARGET_OVERRIDE}"
  fi
  exit 0
fi

XDG_CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
XDG_DAT="${XDG_DATA_HOME:-$HOME/.local/share}"

RYU_CANDIDATES=(
  "${XDG_CFG}/Ryujinx"
  "${HOME}/.var/app/org.ryujinx.Ryujinx/config/Ryujinx"
)

for dir in "${RYU_CANDIDATES[@]}"; do
  if [[ -d "${dir}" ]]; then
    install_ryubing "${dir}"
    installed_count=$((installed_count + 1))
  fi
done

declare -A YUZU_CANDIDATES=(
  ["Eden (XDG Data)"]="${XDG_DAT}/eden"
  ["Eden (XDG Config)"]="${XDG_CFG}/eden"
  ["Eden (Flatpak)"]="${HOME}/.var/app/dev.eden_emu.Eden/data/eden"
  ["Citron (XDG Data)"]="${XDG_DAT}/citron"
  ["Citron (XDG Config)"]="${XDG_CFG}/citron"
  ["Sudachi (XDG Data)"]="${XDG_DAT}/sudachi"
  ["Sudachi (XDG Config)"]="${XDG_CFG}/sudachi"
)

for label in "${!YUZU_CANDIDATES[@]}"; do
  dir="${YUZU_CANDIDATES[$label]}"
  if [[ -d "${dir}" ]]; then
    install_yuzu_family "${label}" "${dir}"
    installed_count=$((installed_count + 1))
  fi
done

if [[ "${installed_count}" -eq 0 ]]; then
  echo "No Ryubing/Ryujinx, Eden, Citron, or Sudachi directories were found automatically." >&2
  echo "Launch your emulator once to initialize its folders, or re-run with:" >&2
  echo "  ./install_linux.sh --target /path/to/emulator/config_or_data_dir" >&2
  exit 1
fi

echo "Done! Installed mods into ${installed_count} emulator location(s)."
