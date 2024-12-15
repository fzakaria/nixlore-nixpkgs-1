From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: build from source
Date: Sun, 15 Dec 2024 18:52:18 +0000
Message-ID: <365210.c2544001714@nixpkgs.nixlore.dev>
In-Reply-To: <365210@nixpkgs.nixlore.dev>
References: <365210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365210#issuecomment-2544001714
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives me the following error:
```
; nix run '.#itch'
18:51:30.579 INFO itch@26.1.9 on electron@33.3.0 in production
18:51:30.630 DEBUG (m/reac/updater) Skipping game update check as requested per environment variable
Gtk-Message: 19:51:30.674: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
18:51:31.045 DEBUG (m/net/register-itch-protocol) Registering itch: protocol for session with user agent Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) itch/26.1.9 Chrome/130.0.6723.152 Electron/33.3.0 Safari/537.36
18:51:31.154 INFO (m/reac/preboot) preboot ran in 112.00ms
18:51:31.156 DEBUG (m/reac/open-at-login) Updating login item settings, open=false, hidden=false
18:51:31.157 DEBUG (m/reac/open-at-login) Copying /usr/share/applications/io.itch.itch.desktop => /home/me/.config/autostart/io.itch.itch.desktop
18:51:31.158 DEBUG (m/reac/winds) Waiting on root window to dispatch boot
18:51:31.976 INFO (m/reac/i18n) Language settings: preference undefined, sniffed it, fallback en
18:51:31.980 DEBUG (m/reac/locales) Reading local locale file /nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/it.json
18:51:31.984 DEBUG (m/reac/locales) Reading remote locale file /nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/it.json
18:51:32.202 INFO (🔧 setup) Setup starting...
18:51:32.203 INFO (🔧 setup) Creating broth manager
18:51:32.204 INFO (🔧 setup) Ensuring broth dependencies, for startup
18:51:32.205 DEBUG (🔧 setup) Package (itch) got version prefix
18:51:32.205 DEBUG (m/reac/locales) Reading local locale file /nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/en.json
18:51:32.207 DEBUG (m/reac/locales) Reading remote locale file /nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/en.json
18:51:32.208 INFO (📦 butler) No chosen version, attempting install...
18:51:32.208 DEBUG (📦 butler) Trying to satisfy semver constraint (^15.20.0)
18:51:32.208 DEBUG (📦 butler) GET (https://broth.itch.zone/butler/linux-amd64/versions)
18:51:32.209 DEBUG (r) HTTP get https://broth.itch.zone/butler/linux-amd64/versions
18:51:32.541 DEBUG (r) Got HTTP 200, content-length: 0 B
18:51:32.547 INFO (📦 butler) Latest is (15.24.0)
18:51:32.566 WARN (📦 butler) Sanity check failed: spawn /home/me/.config/itch/broth/butler/versions/15.24.0/butler ENOENT
18:51:32.569 INFO (📦 butler) Downloading (butler)@(15.24.0)
18:51:32.569 INFO (📦 butler) ...from (https://broth.itch.zone/butler/linux-amd64/15.24.0/butler.zip)
18:51:32.569 INFO (📦 butler) ...to (/home/me/.config/itch/broth/butler/downloads/butler.zip)
18:51:32.572 DEBUG (r) HTTP get https://broth.itch.zone/butler/linux-amd64/15.24.0/butler.zip
18:51:33.261 DEBUG (r) Got HTTP 200, content-length: 8.8 MiB
18:51:33.261 INFO (📦 butler) HTTP 200 https://broth.itch.zone/butler/linux-amd64/15.24.0/butler.zip
18:51:33.396 INFO (📦 butler) 100.0% done, eta 0.0s @ 8.8 MiB/s
18:51:33.396 DEBUG (📦 butler) Awaiting file sink promise
18:51:33.397 INFO (📦 butler) Downloaded 8.8 MiB / 8.8 MiB (9213596 bytes)
18:51:33.397 INFO (📦 butler) Download completed.
18:51:33.398 INFO (📦 butler) Extracting...
18:51:33.400 DEBUG (📦 butler) Total zip entries: 3
18:51:33.400 DEBUG (📦 butler) .zip filesize: 9213596
18:51:33.401 DEBUG (📦 butler) → 7z.so
18:51:33.402 INFO (📦 butler) Extracting /home/me/.config/itch/broth/butler/versions/15.24.0/7z.so
(node:10475) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
18:51:33.443 DEBUG (📦 butler) → butler
18:51:33.443 INFO (📦 butler) Extracting /home/me/.config/itch/broth/butler/versions/15.24.0/butler
18:51:33.731 DEBUG (📦 butler) → libc7zip.so
18:51:33.732 INFO (📦 butler) Extracting /home/me/.config/itch/broth/butler/versions/15.24.0/libc7zip.so
18:51:33.737 INFO (📦 butler) Validating...
18:51:33.757 WARN (📦 butler) Sanity check failed: butler exit code 127, error log:
Could not start dynamically linked executable: /home/me/.config/itch/broth/butler/versions/15.24.0/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
18:51:33.763 DEBUG (📦 butler) Present versions: 15.24.0
18:51:33.763 INFO (📦 butler) Removing obsolete version (15.24.0)
18:51:33.773 ERROR (🔧 setup) setup got error: Error: Could not validate version 15.24.0 of butler
    at Package.doUpgrade (/nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18339:23)
    at async Package.upgrade (/nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18262:13)
    at async Package.ensure (/nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18216:9)
    at async Manager.ensure (/nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18593:13)
    at async initialSetup (/nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18681:9)
    at async /nix/store/ca66dnzy14kb469k00xcrkkzprij9bpa-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18785:9
    at async Promise.all (index 1)
(node:10475) [DEP0003] DeprecationWarning: _writableState.buffer is deprecated. Use _writableState.getBuffer instead.
18:51:34.210 DEBUG (m/reac/locales) Downloading fresh locale file from https://locales.itch.zone/itch/en.json
18:51:34.210 DEBUG (r) HTTP get https://locales.itch.zone/itch/en.json
18:51:34.215 WARN (m/reac/locales) Failed downloading locale for en: net::ERR_NAME_NOT_RESOLVED
[10536:1215/195139.827086:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[10536:1215/195143.439824:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[10536:1215/195143.496394:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
