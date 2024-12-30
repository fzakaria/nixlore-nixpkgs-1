From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Mon, 30 Dec 2024 23:26:53 +0000
Message-ID: <369213.c2566004517@nixpkgs.nixlore.dev>
In-Reply-To: <369213@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#issuecomment-2566004517
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working better now. I have the game on Epic and use Heroic to launch it, but it doesn't seem to be able to. Launching the game manually shows OWML in the lower-left corner as anticipated, but it doesn't launch from the mod manager itself. Log:

```
┌───────────────────>
│keenan in .cache/nixpkgs-review/pr-369213-1 via ❄️  impure (review-shell) 6m26s
❄️ bsh ›
└─>./results/owmods-gui-x86_64-linux/bin/outer-wilds-mod-manager
[17:23:53][INFO] Start of Outer Wilds Mod Manager v0.15.0
[17:23:53][DEBUG] Setup window state
[17:23:53][INFO] File Watcher Setup On Standby
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
[17:23:53][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[17:23:53][INFO] File Watcher: Watching Filesystem
[17:23:53][ERROR] Error starting Mods watcher: Error { kind: PathNotFound, paths: [] }
[17:23:53][ERROR] Error starting Mods watcher: Error { kind: Io(Os { code: 2, kind: NotFound, message: "No such file or directory" }), paths: ["/home/keenan/.local/share/OuterWildsModManager/OWML/OWML.Manifest.json"] }
[17:23:53][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:23:53][DEBUG] Begin construction of local db at /home/keenan/.local/share/OuterWildsModManager/OWML
[17:23:54][DEBUG] Fetching Remote DB At https://ow-mods.github.io/ow-mod-db/database.json
[17:23:54][ERROR] Error Received From Frontend: No such file or directory (os error 2)
At:
@tauri://localhost/assets/SettingsModal-Y-k0Z0Fu.js:1:7067
sO@tauri://localhost/assets/styles-DluToLsM.js:49:34076
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:159:9495
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/MainApp-Ce_swwpl.js:2:22236
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:21:24154
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
t@tauri://localhost/assets/BaseApp-Oqyvvex2.js:21:16398
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:95:8756
Ty@tauri://localhost/assets/BaseApp-Oqyvvex2.js:122:8079
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:94:30846
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:122:12536
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/MainApp-Ce_swwpl.js:2:19354
@tauri://localhost/assets/SettingsModal-Y-k0Z0Fu.js:1:7467
Suspense@unknown:0:0
@tauri://localhost/assets/MainApp-Ce_swwpl.js:2:59172
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:14:15651
br@tauri://localhost/assets/MainApp-Ce_swwpl.js:2:61323
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:159:3576
nav@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:21:24154
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/MainApp-Ce_swwpl.js:2:6255
Cr@tauri://localhost/assets/MainApp-Ce_swwpl.js:2:61803
@tauri://localhost/assets/MainApp-Ce_swwpl.js:7:2230
div@unknown:0:0
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7054
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:14:15651
sO@tauri://localhost/assets/styles-DluToLsM.js:49:34076
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:159:9495
py@tauri://localhost/assets/BaseApp-Oqyvvex2.js:122:4077
Wd@tauri://localhost/assets/BaseApp-Oqyvvex2.js:8:7274
@tauri://localhost/assets/BaseApp-Oqyvvex2.js:218:150
ba@tauri://localhost/assets/MainApp-Ce_swwpl.js:7:3108
Suspense@unknown:0:0
sO@tauri://localhost/assets/styles-DluToLsM.js:49:34076
CG@tauri://localhost/assets/styles-DluToLsM.js:60:337
[17:23:54][DEBUG] Success, Constructing Remote Mod Map
[17:24:01][DEBUG] Begin download of https://github.com/ow-mods/owml/releases/download/2.14.0/OWML.zip to /tmp/nix-shell-1156939-0/.tmpaWMRto/OWML.zip
[17:24:01][DEBUG] Begin extraction of /tmp/nix-shell-1156939-0/.tmpaWMRto/OWML.zip to /home/keenan/.local/share/OuterWildsModManager/OWML
[17:24:02][DEBUG] Skipping Analytics As The ANALYTICS_API_KEY Is Null (ModRequiredInstall)
[17:24:10][DEBUG] Writing Config To /home/keenan/.local/share/ow-mod-man/settings.json
[17:24:10][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:10][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:10][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[17:24:10][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:10][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:32][DEBUG] Writing Config To /home/keenan/.local/share/ow-mod-man/settings.json
[17:24:32][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:32][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:33][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[17:24:33][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:33][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
[17:24:37][DEBUG] Writing Config To /home/keenan/.local/share/ow-mod-man/settings.json
[17:24:37][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:37][WARN] Potentially failed to start game (exit code): Unknown
[17:24:37][WARN] Potentially Failed to Start Game (stdout): (objectpath '/org/freedesktop/portal/desktop/request/1_464/t',)

[17:24:37][WARN] Potentially Failed to Start Game (stderr):
[17:24:37][DEBUG] Reading Config From /home/keenan/.local/share/ow-mod-man/settings.json
[17:24:37][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
[17:24:37][DEBUG] Fetching Alert At: https://raw.githubusercontent.com/ow-mods/ow-mod-db/source/alert-v2.json
```

I used the flake prior to this PR and didn't experience this issue.

QSB still doesn't work (never have gotten it to work on my setup), but I'm sure that's not an OWMM issue.
