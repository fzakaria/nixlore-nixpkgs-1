From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Mon, 30 Dec 2024 13:54:30 +0000
Message-ID: <369213.c2565515487@nixpkgs.nixlore.dev>
In-Reply-To: <369213@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#issuecomment-2565515487
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this Mono error. Doesn't seem to be wrapping. Tried the `outer-wilds-mod-manager` and the .wrapped version. (I don't have `mono` installed system-wide)

![image](https://github.com/user-attachments/assets/0c55dfa1-26d0-45dd-9dc0-9ed002fd919c)

![Screenshot_20241230_074823](https://github.com/user-attachments/assets/6c75b8c9-37a4-44a4-ab9d-2d4deabe6a06)
[Compared to another 'wrapped' package.](https://github.com/user-attachments/assets/00ba9322-dfe2-4a64-b6d8-3dd9434217a7) Maybe it needs `makeWrapper`?

Also seeing an error with Mesa in the logs, could be harmless.
```
[07:39:37][INFO] Start of Outer Wilds Mod Manager v0.15.0
[07:39:37][DEBUG] Setup window state
[07:39:37][INFO] File Watcher Setup On Standby
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
[07:39:38][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[07:39:38][INFO] File Watcher: Watching Filesystem
[07:39:38][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[07:39:38][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:38][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:38][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:38][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
[07:39:38][DEBUG] Fetching Remote DB At https://ow-mods.github.io/ow-mod-db/database.json
[07:39:38][DEBUG] Success, Constructing Remote Mod Map
[07:39:43][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:43][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:43][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:43][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
[07:39:43][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:43][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:43][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:43][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
[07:39:44][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:44][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:44][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:44][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
[07:39:44][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:44][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:44][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:44][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
[07:39:51][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:51][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:51][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:51][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
[07:39:51][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[07:39:51][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/JohnCorby.VanillaFix/manifest.json
[07:39:51][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/Raicuparta.QuantumSpaceBuddies/manifest.json
[07:39:51][DEBUG] Loading Mod With Manifest: /home/keenan/.local/share/OuterWildsModManager/OWML/Mods/_nebula.MenuFramework/manifest.json
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
[07:39:52][DEBUG] Writing Config To /home/keenan/.local/share/ow-mod-man/settings.json
[07:39:52][ERROR] Error Received From Frontend: Can't Start Game: Failed to launch game: Os { code: 2, kind: NotFound, message: "No such file or directory" }. Is Mono Installed?
[07:39:52][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[07:39:53][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[07:39:53][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[07:39:53][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
[07:39:58][DEBUG] Writing Config To /home/keenan/.local/share/ow-mod-man/settings.json
[07:39:58][ERROR] Error Received From Frontend: Can't Start Game: Failed to launch game: Os { code: 2, kind: NotFound, message: "No such file or directory" }. Is Mono Installed?
[07:39:58][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[07:39:58][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[07:39:58][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[07:39:58][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
thread '<unnamed>' panicked at /build/owmods-gui-0.15.0-vendor.tar.gz/glib/src/thread_guard.rs:88:9:
Value accessed from different thread than where it was created
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread '<unnamed>' panicked at /build/owmods-gui-0.15.0-vendor.tar.gz/glib/src/thread_guard.rs:107:9:
Value dropped on a different thread than where it was created
stack backtrace:
```
