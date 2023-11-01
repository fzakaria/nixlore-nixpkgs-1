From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 20:23:05 +0000
Message-ID: <264531.c1789622339@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789622339
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Logseq-linux-x64-0.9.20.AppImage is now installed in /home/iogamaster/.cache/appimage-run/893d0673f78fc75b543533e81363a5f9d1d499b4b80a49de65bcab691071e409
(rsapi) init loggers
[205312:1101/142159.645453:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[205312:1101/142159.645558:ERROR:select_file_dialog_linux_portal.cc(274)] Failed to read portal version property
14:21:59.824 › Logseq App(0.9.20) Starting... 
14:21:59.844 › restore proxy settings {:type "system"}
14:21:59.845 › set proxy to {:type "system"}
[205312:1101/142159.859768:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
MESA-LOADER: failed to retrieve device information
MESA-LOADER: failed to open nvidia-drm: /run/opengl-driver/lib/dri/nvidia-drm_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
14:22:07.024 › :electron.handler/watch-dir {:path "/home/iogamaster/.logseq/config"}
14:22:16.341 › window-all-closed Quitting...
```

Log from the Appimage using `appimage-run`, these issues are not present. It has to do with the nix store and permissions then.
