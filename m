From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: build from source
Date: Wed, 18 Dec 2024 19:47:18 +0000
Message-ID: <365210.c2552140608@nixpkgs.nixlore.dev>
In-Reply-To: <365210@nixpkgs.nixlore.dev>
References: <365210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365210#issuecomment-2552140608
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still the same error
```
; nix run '.#itch'
19:46:37.934 INFO itch@26.1.9 on electron@33.3.0 in production
19:46:37.990 DEBUG (m/reac/updater) Skipping game update check as requested per environment variable
Gtk-Message: 20:46:38.036: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
19:46:38.504 DEBUG (m/net/register-itch-protocol) Registering itch: protocol for session with user agent Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) itch/26.1.9 Chrome/130.0.6723.152 Electron/33.3.0 Safari/537.36
19:46:38.607 INFO (m/reac/preboot) preboot ran in 108.00ms
19:46:38.611 DEBUG (m/reac/open-at-login) Updating login item settings, open=false, hidden=false
19:46:38.611 DEBUG (m/reac/open-at-login) Copying /usr/share/applications/io.itch.itch.desktop => /home/me/.config/autostart/io.itch.itch.desktop
19:46:38.612 DEBUG (m/reac/winds) Waiting on root window to dispatch boot
19:46:39.440 INFO (m/reac/i18n) Language settings: preference undefined, sniffed it, fallback en
19:46:39.443 DEBUG (m/reac/locales) Reading local locale file /nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/it.json
19:46:39.448 DEBUG (m/reac/locales) Reading remote locale file /nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/it.json
19:46:39.551 INFO (🔧 setup) Setup starting...
19:46:39.552 INFO (🔧 setup) Creating broth manager
19:46:39.553 INFO (🔧 setup) Ensuring broth dependencies, for startup
19:46:39.554 INFO (📦 butler) Looking for local binary...
19:46:39.555 INFO (📦 butler) Found at (/nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler)
19:46:39.556 DEBUG (📦 butler) spawning /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler :: -V
19:46:39.578 DEBUG (🔧 setup) Package (itch) got version prefix
19:46:39.579 DEBUG (m/reac/locales) Reading local locale file /nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/en.json
19:46:39.586 DEBUG (m/reac/locales) Reading remote locale file /nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/src/static/locales/en.json
19:46:39.586 DEBUG (🔧 setup) Package (butler) got version prefix
19:46:39.586 INFO (🔧 setup) Refreshing butlerd!
19:46:39.586 INFO (🔧 setup) Spinning up butlerd instance 1...
19:46:39.606 INFO (🔧 setup) ...waiting for endpoint from butlerd instance 1...
19:46:39.609 ERROR (🔧 setup) butlerd instance 1 threw:
19:46:39.612 ERROR (🔧 setup) Error: butler exit code 127, error log:
Could not start dynamically linked executable: /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
    at onClose (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1333:24)
    at ChildProcess.<anonymous> (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1337:21)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1104:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:343:12)
19:46:39.612 INFO (🔧 setup) butlerd instance 1 has closed.
19:46:39.612 ERROR while reacting to packageGotVersionPrefix: Error: butler exit code 127, error log:
Could not start dynamically linked executable: /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
    at onClose (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1333:24)
    at ChildProcess.<anonymous> (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1337:21)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1104:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:343:12)
19:46:39.614 INFO (📦 itch-setup) No chosen version, attempting install...
19:46:39.614 INFO (📦 itch-setup) No valid version, but not required at startup. Skipping
19:46:39.615 INFO (🔧 setup) Never set up 26.1.9 successfully before, forcing components upgrade check
19:46:39.615 WARN (📦 self) itch-setup: no prefix (not installed yet?)
19:46:39.616 INFO (📦 butler) Using local, so, not upgrading.
19:46:39.616 DEBUG (📦 itch-setup) Trying to satisfy semver constraint (^1.8.0)
19:46:39.617 DEBUG (📦 itch-setup) GET (https://broth.itch.zone/itch-setup/linux-amd64/versions)
19:46:39.617 DEBUG (r) HTTP get https://broth.itch.zone/itch-setup/linux-amd64/versions
19:46:40.215 DEBUG (r) Got HTTP 200, content-length: 0 B
19:46:40.219 INFO (📦 itch-setup) Latest is (1.27.0)
19:46:40.220 DEBUG (📦 itch-setup) spawning /home/me/.config/itch/broth/itch-setup/versions/1.27.0/itch-setup :: --version
19:46:40.237 WARN (📦 itch-setup) Sanity check failed: spawn /home/me/.config/itch/broth/itch-setup/versions/1.27.0/itch-setup ENOENT
19:46:40.241 INFO (📦 itch-setup) Downloading (itch-setup)@(1.27.0)
19:46:40.241 INFO (📦 itch-setup) ...from (https://broth.itch.zone/itch-setup/linux-amd64/1.27.0/itch-setup.zip)
19:46:40.241 INFO (📦 itch-setup) ...to (/home/me/.config/itch/broth/itch-setup/downloads/itch-setup.zip)
19:46:40.243 DEBUG (r) HTTP get https://broth.itch.zone/itch-setup/linux-amd64/1.27.0/itch-setup.zip
19:46:40.892 DEBUG (r) Got HTTP 200, content-length: 5.7 MiB
19:46:40.892 INFO (📦 itch-setup) HTTP 200 https://broth.itch.zone/itch-setup/linux-amd64/1.27.0/itch-setup.zip
19:46:40.990 INFO (📦 itch-setup) 100.0% done, eta 0.0s @ 5.7 MiB/s
19:46:40.991 DEBUG (📦 itch-setup) Awaiting file sink promise
19:46:40.992 INFO (📦 itch-setup) Downloaded 5.7 MiB / 5.7 MiB (6014218 bytes)
19:46:40.992 INFO (📦 itch-setup) Download completed.
19:46:40.992 INFO (📦 itch-setup) Extracting...
19:46:40.995 DEBUG (📦 itch-setup) Total zip entries: 1
19:46:40.995 DEBUG (📦 itch-setup) .zip filesize: 6014218
19:46:40.999 DEBUG (📦 itch-setup) → itch-setup
19:46:41.005 INFO (📦 itch-setup) Extracting /home/me/.config/itch/broth/itch-setup/versions/1.27.0/itch-setup
(node:247149) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
19:46:41.388 INFO (📦 itch-setup) Validating...
19:46:41.388 DEBUG (📦 itch-setup) spawning /home/me/.config/itch/broth/itch-setup/versions/1.27.0/itch-setup :: --version
19:46:41.407 INFO (📦 itch-setup) Validated!
19:46:41.408 INFO (📦 itch-setup) Marking (1.27.0) as chosen version
19:46:41.411 INFO (📦 itch-setup) Switching to (1.27.0)
19:46:41.413 DEBUG (🔧 setup) Package (itch-setup) got version prefix
19:46:41.420 DEBUG (📦 itch-setup) Present versions: 1.27.0
19:46:41.422 DEBUG (🔧 setup) Waiting for butler promise...
19:46:41.612 WARN (🔧 setup) Still no new butlerd endpoint 2s after butlerd instance 1 threw, refreshing...
19:46:41.612 INFO (🔧 setup) Refreshing butlerd!
19:46:41.612 INFO (🔧 setup) Spinning up butlerd instance 2...
19:46:41.633 INFO (🔧 setup) ...waiting for endpoint from butlerd instance 2...
19:46:41.635 ERROR (🔧 setup) butlerd instance 2 threw:
19:46:41.635 ERROR (🔧 setup) Error: butler exit code 127, error log:
Could not start dynamically linked executable: /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
    at onClose (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1333:24)
    at ChildProcess.<anonymous> (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1337:21)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1104:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:343:12)
19:46:41.636 INFO (🔧 setup) butlerd instance 2 has closed.
19:46:41.637 DEBUG (m/reac/locales) Downloading fresh locale file from https://locales.itch.zone/itch/en.json
19:46:41.637 DEBUG (r) HTTP get https://locales.itch.zone/itch/en.json
19:46:41.641 WARN (m/reac/locales) Failed downloading locale for en: net::ERR_NAME_NOT_RESOLVED
19:46:43.636 WARN (🔧 setup) Still no new butlerd endpoint 2s after butlerd instance 2 threw, refreshing...
19:46:43.636 INFO (🔧 setup) Refreshing butlerd!
19:46:43.636 INFO (🔧 setup) Spinning up butlerd instance 3...
19:46:43.660 INFO (🔧 setup) ...waiting for endpoint from butlerd instance 3...
19:46:43.662 ERROR (🔧 setup) butlerd instance 3 threw:
19:46:43.662 ERROR (🔧 setup) Error: butler exit code 127, error log:
Could not start dynamically linked executable: /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
    at onClose (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1333:24)
    at ChildProcess.<anonymous> (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1337:21)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1104:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:343:12)
19:46:43.662 INFO (🔧 setup) butlerd instance 3 has closed.
19:46:45.662 WARN (🔧 setup) Still no new butlerd endpoint 2s after butlerd instance 3 threw, refreshing...
19:46:45.662 INFO (🔧 setup) Refreshing butlerd!
19:46:45.662 INFO (🔧 setup) Spinning up butlerd instance 4...
19:46:45.680 INFO (🔧 setup) ...waiting for endpoint from butlerd instance 4...
19:46:45.681 ERROR (🔧 setup) butlerd instance 4 threw:
19:46:45.681 ERROR (🔧 setup) Error: butler exit code 127, error log:
Could not start dynamically linked executable: /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
    at onClose (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1333:24)
    at ChildProcess.<anonymous> (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1337:21)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1104:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:343:12)
19:46:45.681 INFO (🔧 setup) butlerd instance 4 has closed.
19:46:46.422 ERROR (🔧 setup) setup got error: Error: Timed out while connecting to butlerd
    at Timeout._onTimeout (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:18705:28)
    at listOnTimeout (node:internal/timers:581:17)
    at process.processTimers (node:internal/timers:519:7)
(node:247149) [DEP0003] DeprecationWarning: _writableState.buffer is deprecated. Use _writableState.getBuffer instead.
19:46:47.682 WARN (🔧 setup) Still no new butlerd endpoint 2s after butlerd instance 4 threw, refreshing...
19:46:47.682 INFO (🔧 setup) Refreshing butlerd!
19:46:47.683 INFO (🔧 setup) Spinning up butlerd instance 5...
19:46:47.701 INFO (🔧 setup) ...waiting for endpoint from butlerd instance 5...
19:46:47.702 ERROR (🔧 setup) butlerd instance 5 threw:
19:46:47.702 ERROR (🔧 setup) Error: butler exit code 127, error log:
Could not start dynamically linked executable: /nix/store/a5zjsshy2rn4rk7wrh3nxlb2qc221nwf-source/butler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
    at onClose (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1333:24)
    at ChildProcess.<anonymous> (/nix/store/7qx8chcs3mpypia7cawrybxr3kgi9ix3-itch-26.1.9/share/itch/resources/app.asar/dist/main/main.bundle.js:1337:21)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1104:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:343:12)
19:46:47.702 INFO (🔧 setup) butlerd instance 5 has closed.
^C
```
