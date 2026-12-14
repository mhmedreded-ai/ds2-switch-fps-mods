# Demon Slayer: Kimetsu no Yaiba – The Hinokami Chronicles 2 (Switch) — Universal 60 / 120 FPS Mods

Cross-platform **60 FPS** and **120 FPS** mods for **Demon Slayer -Kimetsu no Yaiba- The Hinokami Chronicles 2** on Nintendo Switch (**v2.01**), compatible with:

- **PC (Linux & Windows):** Ryubing / Ryujinx, Eden, Citron, Sudachi
- **Android Tablets (HONOR MagicPad 2 / Snapdragon Adreno):** Eden, Citron, Sudachi
- **Modded Switch (Atmosphere):** IPSwitch ExeFS patches + Atmosphere cheats

> ⚠️ **Important:** Enable **only ONE** FPS mod at a time (`60FPS_Mod` **OR** `120FPS_Mod`), never both simultaneously.

---

## Game & Patch Details

| Field | Value |
| :--- | :--- |
| **Title** | Demon Slayer -Kimetsu no Yaiba- The Hinokami Chronicles 2 |
| **Title ID** | `0100AD80208A8000` |
| **Game Version** | `v2.01` (`v1114112`) |
| **Main NSO Build ID (`.pchtxt`)** | `23F5E6C535C45844A242B4F0BB62BD2D` |
| **Short Cheat Build ID (`.txt`)** | `23F5E6C535C45844` |

### What These Mods Fix
Each mod includes both an **ExeFS IPSwitch `.pchtxt` patch** (primary) and a **Cheat `.txt` fallback**:
1. **NVN VSync Interval Unlock:** Forces `r.VSync = 0` (`nvnWindowSetPresentInterval(0)`) to remove the stock 30 FPS (`SyncInterval=2`) lock.
2. **Unreal Engine 5 Fixed Frame Rate Bypass:** Clears the `bUseFixedFrameRate` flag (`GEngine + 0xB1C` bit 6) per frame so physics and gameplay do not run in slow motion or double speed.
3. **Target FPS Cap (`t.MaxFPS`):** Sets `UEngine::GetMaxTickRate` and `UEngine::GetMaxFPS` to `60.0` FPS (`60FPS_Mod`) or `120.0` FPS (`120FPS_Mod`).
4. **Gravity Frametime Scaling Fix:** Scales vertical gravity math by `FApp::DeltaTime * 30.0` so jump/aerial physics stay 1:1 accurate at 60 FPS and 120 FPS (based on `FPSLocker-Warehouse` research).

---

## Repository Structure

```text
ds2-switch-fps-mods/
├── mods/
│   └── 0100AD80208A8000/
│       ├── 60FPS_Mod/
│       │   ├── cheats/23F5E6C535C45844.txt
│       │   └── exefs/23F5E6C535C45844A242B4F0BB62BD2D.pchtxt
│       └── 120FPS_Mod/
│           ├── cheats/23F5E6C535C45844.txt
│           └── exefs/23F5E6C535C45844A242B4F0BB62BD2D.pchtxt
├── releases/
│   ├── DS2_60FPS_Mod_Universal.zip
│   └── DS2_120FPS_Mod_Universal.zip
├── install_linux.sh
├── LICENSE
└── README.md
```

---

## PC Setup (Linux & Windows)

### 1. Automatic Installation (Linux)
```bash
git clone https://github.com/mhmedreded-ai/ds2-switch-fps-mods.git
cd ds2-switch-fps-mods
chmod +x install_linux.sh
./install_linux.sh
```
The script auto-detects Ryubing/Ryujinx (`~/.config/Ryujinx`, Flatpak) and Eden/Citron/Sudachi (`~/.local/share/{eden,citron,sudachi}`), installs both mods, and enables `60FPS_Mod` by default in Ryubing (`120FPS_Mod` disabled). You can also pass `--target /path/to/emulator/dir`.

### 2. Manual Installation (Windows & Linux)
- **Ryubing / Ryujinx:**
  - Extract or copy `mods/0100AD80208A8000/60FPS_Mod` (and `120FPS_Mod`) into:
    - **Windows:** `%APPDATA%\Ryujinx\mods\contents\0100AD80208A8000\`
    - **Linux:** `~/.config/Ryujinx/mods/contents/0100ad80208a8000/`
  - Right-click the game in Ryubing -> **Manage Mods** -> keep **only one** FPS mod checked (`60FPS_Mod` or `120FPS_Mod`).
- **Eden / Citron / Sudachi (PC):**
  - Right-click the game -> **Open Mod Data Location** (or copy into `load/0100AD80208A8000/`), paste `60FPS_Mod` / `120FPS_Mod`, then open **Properties -> Add-Ons** and enable only one mod.

### 3. Recommended PC Graphics Settings (1:1 Original Textures + High FPS)
For **100% original Switch texture fidelity** in **Ryubing** (or **Eden**):
- **Graphics Backend:** `Vulkan` (bound to your discrete NVIDIA/AMD GPU)
  - *Linux Hybrid Laptop Tip (Intel + NVIDIA):* Ensure Vulkan selects the NVIDIA ICD rather than the Intel iGPU:
    ```bash
    VK_DRIVER_FILES=/usr/share/vulkan/icd.d/nvidia_icd.json
    ```
- **Texture Recompression:** **Disabled** (`false`) — preserves native BCn textures 1:1 with Switch hardware.
- **Graphics Backend Multithreading:** `Auto` / `On`
- **Shader Cache:** `Enabled`
- **Macro HLE:** `Enabled`
- **Resolution Scale:** `1x (Native)` or `2x`
- **Anisotropic Filtering:** `Auto`
- **Anti-Aliasing / Scaling Filter:** `None` + `Bilinear` (avoids blurring/sharpening artifacts over native artwork)
- **VSync:** **Disabled** (`Unbounded`) so 60 FPS / 120 FPS mods are not capped.

---

## Android Tablet Setup (HONOR MagicPad 2 / Snapdragon Adreno — Eden / Citron)

The **HONOR MagicPad 2** (Snapdragon 8s Gen 3 / Adreno GPU) runs best with **Eden** or **Citron**, a **Mesa Turnip** Vulkan driver, and the **`DS2_60FPS_Mod_Universal.zip`** package (recommended over 120 FPS on mobile for sustained thermal stability).

### Option A — One-Tap Import via Emulator UI
1. Download `releases/DS2_60FPS_Mod_Universal.zip` onto your tablet.
2. Open **Eden** or **Citron**, tap and hold **Demon Slayer: The Hinokami Chronicles 2**.
3. Tap **Add-Ons / Mods** -> **Install Mods** -> select `DS2_60FPS_Mod_Universal.zip`.
4. Confirm `60FPS_Mod` is toggled **ON** in **Add-Ons**.

### Option B — Manual Folder Placement (via ZArchiver / PC USB)
Extract `60FPS_Mod` from `DS2_60FPS_Mod_Universal.zip` into:
```text
Internal Storage/Android/data/<emulator_package>/files/load/0100AD80208A8000/60FPS_Mod/
```
*(Replace `<emulator_package>` with your Eden/Citron package folder, e.g., `dev.eden.eden_emulator` or `org.citron.citron_emu`.)*

### Recommended Android Settings (HONOR MagicPad 2)
- **GPU Driver:** Custom **Mesa Turnip** Adreno Vulkan driver (v24.x / v25.x)
- **Graphics Backend:** `Vulkan`
- **Texture Recompression:** **Disabled** (or keep default if RAM-limited, disable for 1:1 textures)
- **Resolution:** `1x (720p/1080p Docked or Handheld)`
- **VSync:** `Off (Immediate / Mailbox)`
- **Disk Shader Cache & Asynchronous Shaders:** `Enabled`

---

## الدليل بالعربية (Arabic Setup Guide)

### نظرة عامة
تحتوي هذه الحزمة على مود **60 إطار (60 FPS)** ومود **120 إطار (120 FPS)** للعبة **Demon Slayer: Kimetsu no Yaiba – The Hinokami Chronicles 2** التحديث **v2.01** (`0100AD80208A8000`، رقم البناء `23F5E6C535C45844A242B4F0BB62BD2D`) مع إصلاح فيزياء الجاذبية (`DeltaTime`) لتعمل الحركات والقفزات بالسرعة الطبيعية تماماً.

> ⚠️ **تنبيه مهم:** فعّل مود **واحد فقط** في نفس الوقت (`60FPS_Mod` **أو** `120FPS_Mod`) ولا تقم بتفعيل الاثنين معاً.

### أولاً: التثبيت على الكمبيوتر (Linux / Windows — محاكي Ryubing أو Eden)
- **على نظام لينكس (التثبيت التلقائي):**
  ```bash
  git clone https://github.com/mhmedreded-ai/ds2-switch-fps-mods.git
  cd ds2-switch-fps-mods
  chmod +x install_linux.sh
  ./install_linux.sh
  ```
- **على نظام ويندوز (التثبيت اليدوي):**
  - افتح محاكي **Ryubing** واضغط بزر الفأرة الأيمن على اللعبة ← **Manage Mods** (أو انسخ مجلد `60FPS_Mod` و `120FPS_Mod` إلى `%APPDATA%\Ryujinx\mods\contents\0100AD80208A8000\`).
  - فعّل `60FPS_Mod` (أو `120FPS_Mod` للشاشات السريعة).
- **أفضل إعدادات الرسوميات لدقة خامات أصلية 1:1 بدون أي تشويه:**
  - **Graphics Backend:** `Vulkan` مع اختيار كرت الشاشة الخارجي (مثل `RTX 5060`).
  - **Disable Texture Recompression:** إيقاف إعادة ضغط الخامات (`false`) للحفاظ على الخامات الأصلية بنسبة 100%.
  - **Resolution Scale:** `1x` أو `2x`، **Anti-Aliasing:** `None`، **Scaling Filter:** `Bilinear`.
  - **VSync:** **معطّل (Disabled / Unbounded)** حتى لا يتقيد المود بـ 30 إطار.
  - **Shader Cache** و **Macro HLE** و **Backend Multithreading:** مفعّلة (`Enabled / Auto`).

### ثانياً: التثبيت على التابلت (HONOR MagicPad 2 — محاكي Eden / Citron)
1. قم بتحميل ملف **`releases/DS2_60FPS_Mod_Universal.zip`** على التابلت (موصى به جداً بـ 60 إطار للحفاظ على ثبات الأداء والحرارة على معالج Snapdragon).
2. افتح محاكي **Eden** أو **Citron**، واضغط مطوّلاً على اللعبة ← **Add-Ons / Mods** ← **Install Mods** واختر ملف `.zip` مباشرة.
3. إذا لم يدعم التثبيت المباشر، فك الضغط باستخدام **ZArchiver** وضع مجلد `60FPS_Mod` داخل المسار:
   `Android/data/<اسم حزمة المحاكي>/files/load/0100AD80208A8000/60FPS_Mod/`
4. في إعدادات المحاكي على الأندرويد: استخدم تعريف **Mesa Turnip Vulkan**، واجعل **VSync** معطّلاً (`Off / Immediate`)، والدقة `1x` مع تفعيل **Shader Cache**.

---

## Legal / DMCA Notice

This repository contains **only** clean-room binary offset patches (`.pchtxt`), cheat text files (`.txt`), an installation script, and documentation.
**No** Nintendo Switch cryptographic keys (`prod.keys` / `title.keys`), system firmware, copyrighted executables, ROMs (`.nsp` / `.xci`), or game assets are included or hosted here.

## Credits
- Gravity frametime scaling offsets informed by [FPSLocker-Warehouse](https://github.com/masagrator/FPSLocker-Warehouse).
- Patch verification and packaging for Ryubing, Eden, Citron, and Atmosphere.
