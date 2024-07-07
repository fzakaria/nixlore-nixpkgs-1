From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlib: change nose to pynose
Date: Sun, 07 Jul 2024 06:07:38 +0000
Message-ID: <325179.c2212336411@nixpkgs.nixlore.dev>
In-Reply-To: <325179@nixpkgs.nixlore.dev>
References: <325179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325179#issuecomment-2212336411
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 325179` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build and are new build failures:

- herbstluftwm: plain log <https://termbin.com/6j2l>
- herbstluftwm.doc: plain log <https://termbin.com/cbpc>
- herbstluftwm.man: plain log <https://termbin.com/yhw0>
- nwg-panel: log was empty
- nwg-panel.dist: log was empty
- plover.dev: plain log <https://termbin.com/l67k>
- plover.dev.dist: plain log <https://termbin.com/e90x>

128 packages built:

- activitywatch
- adl
- autokey
- autokey.dist
- autotiling
- autotiling.dist
- aw-watcher-afk
- aw-watcher-afk.dist
- aw-watcher-window
- aw-watcher-window.dist
- bitwarden-menu
- bitwarden-menu.dist
- caffeine-ng
- ctpv
- discover-overlay
- discover-overlay.dist
- dockbarx
- dockbarx.dist
- flashfocus
- flashfocus.dist
- flitter
- gscreenshot
- gscreenshot.dist
- gwe
- handheld-daemon
- handheld-daemon.dist
- hushboard
- hushboard.dist
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-resurrect
- i3-resurrect.dist
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- joystickwake
- joystickwake.dist
- kazam
- kazam.dist
- keepmenu
- keepmenu.dist
- keyd
- kitti3
- kitti3.dist
- ledfx
- ledfx.dist
- solaar.udev (logitech-udev-rules)
- miniplayer
- miniplayer.dist
- neofetch
- neofetch.man
- nwg-displays
- nwg-displays.dist
- nwg-wrapper
- nwg-wrapper.dist
- plasma-hud
- plex-mpv-shim
- plex-mpv-shim.dist
- pokete
- python311Packages.dragonfly
- python311Packages.dragonfly.dist
- python311Packages.ewmh
- python311Packages.ewmh.dist
- python311Packages.i3ipc
- python311Packages.i3ipc.dist
- python311Packages.mouseinfo
- python311Packages.mouseinfo.dist
- python311Packages.powerline
- python311Packages.powerline.dist
- python311Packages.py3status
- python311Packages.py3status.dist
- python311Packages.pyautogui
- python311Packages.pyautogui.dist
- python311Packages.pynput
- python311Packages.pynput.dist
- python311Packages.pyscreeze
- python311Packages.pyscreeze.dist
- python311Packages.pystray
- python311Packages.pystray.dist
- python311Packages.ueberzug
- python311Packages.ueberzug.dist
- python311Packages.xlib
- python311Packages.xlib.dist
- python312Packages.dragonfly
- python312Packages.dragonfly.dist
- python312Packages.ewmh
- python312Packages.ewmh.dist
- python312Packages.i3ipc
- python312Packages.i3ipc.dist
- python312Packages.mouseinfo
- python312Packages.mouseinfo.dist
- python312Packages.py3status
- python312Packages.py3status.dist
- python312Packages.pyautogui
- python312Packages.pyautogui.dist
- python312Packages.pynput
- python312Packages.pynput.dist
- python312Packages.pyscreeze
- python312Packages.pyscreeze.dist
- python312Packages.pystray
- python312Packages.pystray.dist
- ueberzug (python312Packages.ueberzug)
- ueberzug.dist (python312Packages.ueberzug.dist)
- python312Packages.xlib
- python312Packages.xlib.dist
- raiseorlaunch
- raiseorlaunch.dist
- remarkable-mouse
- remarkable-mouse.dist
- safeeyes
- safeeyes.dist
- solaar
- solaar.dist
- streamdeck-ui
- streamdeck-ui.dist
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- xfce.xfce4-dockbarx-plugin
- xkeysnail
- xkeysnail.dist
- xpaste
- xpaste.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

activitywatch:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;

got build log for '/nix/store/q2ri9rj6jjws8xx8j2c2zw9icyxkgrp5-activitywatch-0.12.2' from 'daemon'
When evaluating attribute ‘activitywatch’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders/default.nix:469:7:
```
    |
469 |     , paths
    |       ^
```
handheld-daemon.dist:

got build log for '/nix/store/f7l7967rhrh2qqiivsa60dki283mhgjj-handheld-daemon-2.7.2-dist' from 'daemon'
When evaluating attribute ‘handheld-daemon.dist’:
warning: unused-argument
Unused argument: `config`.
Near pkgs/by-name/ha/handheld-daemon/package.nix:2:3:
```
  |
2 |   config,
  |   ^
```
handheld-daemon:

got build log for '/nix/store/cb1x8x5wy9fh4fvjxbpw6dp6s4d1qjmb-handheld-daemon-2.7.2' from 'daemon'
When evaluating attribute ‘handheld-daemon’:
warning: unused-argument
Unused argument: `config`.
Near pkgs/by-name/ha/handheld-daemon/package.nix:2:3:
```
  |
2 |   config,
  |   ^
```
joystickwake.dist:

got build log for '/nix/store/5qj8n2gbyjz0a76lgka3rxfwlqqmcz9y-joystickwake-0.4.2-dist' from 'daemon'
When evaluating attribute ‘joystickwake.dist’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/games/joystickwake/default.nix:21:
```
   |
21 |     description = "Joystick-aware screen waker";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

joystickwake:

got build log for '/nix/store/chl2gnqasn127aa9s7nnby65k825xn8w-joystickwake-0.4.2' from 'daemon'
When evaluating attribute ‘joystickwake’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/games/joystickwake/default.nix:21:
```
   |
21 |     description = "Joystick-aware screen waker";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

ledfx:

got build log for '/nix/store/vi7dyrw5qb5lpybbk9falp3hi5m2sib2-python3.12-ledfx-2.0.99' from 'daemon'
When evaluating attribute ‘ledfx’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/audio/ledfx/default.nix:69:
```
   |
69 |     description = "Network based LED effect controller with support for advanced real-time audio effects";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

plover.dev.dist:

error: build log of '/nix/store/ngbmiq6vhvnha7n1dz54cipqxkg6awf8-python3.12-plover-4.0.0.dev10-dist' is not available
When evaluating attribute ‘plover.dev.dist’:
warning: unused-argument
Unused argument: `wmctrl`.
Near pkgs/applications/misc/plover/default.nix:1:42:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, wmctrl, qtbase, mkDerivationWith }:
  |                                          ^
```
warning: unused-argument
Unused argument: `qtbase`.
Near pkgs/applications/misc/plover/default.nix:1:50:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, wmctrl, qtbase, mkDerivationWith }:
  |                                                  ^
```
plover.dev:

error: build log of '/nix/store/39wdivjwidsh86gyfq3gqjiybgv0hxm5-python3.12-plover-4.0.0.dev10' is not available
When evaluating attribute ‘plover.dev’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/plover/default.nix:14:7:
```
   |
14 |       license     = licenses.gpl2;
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `wmctrl`.
Near pkgs/applications/misc/plover/default.nix:1:42:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, wmctrl, qtbase, mkDerivationWith }:
  |                                          ^
```
warning: unused-argument
Unused argument: `qtbase`.
Near pkgs/applications/misc/plover/default.nix:1:50:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, wmctrl, qtbase, mkDerivationWith }:
  |                                                  ^
```
python311Packages.dragonfly.dist:

got build log for '/nix/store/72bg5blr50y70qbk7xz0x5c8a0nczpwm-python3.11-dragonfly-0.35.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.dragonfly.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dragonfly/default.nix:77:5:
```
   |
77 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.dragonfly:

got build log for '/nix/store/g18yiqq3qkypa5736r30gb6h3ijf247c-python3.11-dragonfly-0.35.0' from 'daemon'
When evaluating attribute ‘python311Packages.dragonfly’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dragonfly/default.nix:77:5:
```
   |
77 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.ewmh.dist:

got build log for '/nix/store/acc2ambbqbqqihsv75r5196ax38hkqrf-python3.11-ewmh-0.1.6-dist' from 'daemon'
When evaluating attribute ‘python311Packages.ewmh.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ewmh/default.nix:25:
```
   |
25 |     description = "Implementation of EWMH (Extended Window Manager Hints), based on Xlib";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.ewmh:

got build log for '/nix/store/mnxa1yz40z2bc9dcfrn7rphb8k90gqv0-python3.11-ewmh-0.1.6' from 'daemon'
When evaluating attribute ‘python311Packages.ewmh’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ewmh/default.nix:25:
```
   |
25 |     description = "Implementation of EWMH (Extended Window Manager Hints), based on Xlib";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.mouseinfo.dist:

got build log for '/nix/store/4qwyxqbqy2zkb6xq2fmlp8kw7b3lj5xq-python3.11-mouseinfo-0.1.3-dist' from 'daemon'
When evaluating attribute ‘python311Packages.mouseinfo.dist’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mouseinfo/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mouseinfo/default.nix:36:
```
   |
36 |     description = "Application to display XY position and RGB color information for the pixel currently under the mouse. Works on Python 2 and 3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.mouseinfo:

got build log for '/nix/store/6fzddxj9i94rpw8vbbqx4mpww8qgc3pn-python3.11-mouseinfo-0.1.3' from 'daemon'
When evaluating attribute ‘python311Packages.mouseinfo’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mouseinfo/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mouseinfo/default.nix:36:
```
   |
36 |     description = "Application to display XY position and RGB color information for the pixel currently under the mouse. Works on Python 2 and 3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.powerline.dist:

got build log for '/nix/store/47wfxmj04di1fng1pril8cjqfn91kdwg-python3.11-powerline-2.8.3-dist' from 'daemon'
When evaluating attribute ‘python311Packages.powerline.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/powerline/default.nix:52:3:
```
   |
52 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/powerline/default.nix:54:
```
   |
54 |     description = "Ultimate statusline/prompt utility";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.powerline:

got build log for '/nix/store/55jh1sgxlxqxk8vhm8laiyal7mhwv3hy-python3.11-powerline-2.8.3' from 'daemon'
When evaluating attribute ‘python311Packages.powerline’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/powerline/default.nix:52:3:
```
   |
52 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/powerline/default.nix:54:
```
   |
54 |     description = "Ultimate statusline/prompt utility";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.py3status.dist:

got build log for '/nix/store/zlyksf3pf57drki4xaqifhqlrid9kxpc-python3.11-py3status-3.58-dist' from 'daemon'
When evaluating attribute ‘python311Packages.py3status.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/py3status/default.nix:71:5:
```
   |
71 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/py3status/default.nix:67:
```
   |
67 |     description = "Extensible i3status wrapper";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.py3status:

got build log for '/nix/store/6y3nkf2gvll5dy87f4n36k7i0g578h0k-python3.11-py3status-3.58' from 'daemon'
When evaluating attribute ‘python311Packages.py3status’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/py3status/default.nix:71:5:
```
   |
71 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/py3status/default.nix:67:
```
   |
67 |     description = "Extensible i3status wrapper";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.pynput.dist:

got build log for '/nix/store/snqw4xa8y7xc15hap65d8kv4fnp86ifw-python3.11-pynput-1.7.6-dist' from 'daemon'
When evaluating attribute ‘python311Packages.pynput.dist’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynput/default.nix:67:5:
```
   |
67 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynput/default.nix:65:
```
   |
65 |     description = "Library to control and monitor input devices";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.pynput:

got build log for '/nix/store/i90gyvbgq8rsdvfvn6iar3m5i0p8cr8f-python3.11-pynput-1.7.6' from 'daemon'
When evaluating attribute ‘python311Packages.pynput’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynput/default.nix:67:5:
```
   |
67 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynput/default.nix:65:
```
   |
65 |     description = "Library to control and monitor input devices";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.ueberzug.dist:

got build log for '/nix/store/c7dpzpaacdgf4a2845awbkny976r0jhm-python3.11-ueberzug-18.1.9-dist' from 'daemon'
When evaluating attribute ‘python311Packages.ueberzug.dist’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ueberzug/default.nix:48:5:
```
   |
48 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python311Packages.ueberzug:

got build log for '/nix/store/5295wbm7ksdfz0h82fqji8vz5p11qj8q-python3.11-ueberzug-18.1.9' from 'daemon'
When evaluating attribute ‘python311Packages.ueberzug’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ueberzug/default.nix:48:5:
```
   |
48 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python311Packages.xlib.dist:

got build log for '/nix/store/wa2li51r9ryq2y698hvy4yajlfh1qqza-python3.11-xlib-0.33-dist' from 'daemon'
When evaluating attribute ‘python311Packages.xlib.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xlib/default.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/xlib/default.nix:9:3:
```
  |
9 |   python,
  |   ^
```
python311Packages.xlib:

got build log for '/nix/store/jism3yjmakl439g8xvwx2yy5zbnby016-python3.11-xlib-0.33' from 'daemon'
When evaluating attribute ‘python311Packages.xlib’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xlib/default.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/xlib/default.nix:9:3:
```
  |
9 |   python,
  |   ^
```
python312Packages.dragonfly.dist:

got build log for '/nix/store/8kkwaayk5yrznnbcvvpfkz3ggmikgxp5-python3.12-dragonfly-0.35.0-dist' from 'daemon'
When evaluating attribute ‘python312Packages.dragonfly.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dragonfly/default.nix:77:5:
```
   |
77 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.dragonfly:

got build log for '/nix/store/s673n8ny1gi1knm7yyl0wpa0b3xqy6hz-python3.12-dragonfly-0.35.0' from 'daemon'
When evaluating attribute ‘python312Packages.dragonfly’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dragonfly/default.nix:77:5:
```
   |
77 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.ewmh.dist:

got build log for '/nix/store/s1y5vra945ag263l6bbbv3fnfm8c4qjs-python3.12-ewmh-0.1.6-dist' from 'daemon'
When evaluating attribute ‘python312Packages.ewmh.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ewmh/default.nix:25:
```
   |
25 |     description = "Implementation of EWMH (Extended Window Manager Hints), based on Xlib";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.ewmh:

got build log for '/nix/store/yi5w1vkkd0mrgg4vj9zsxi3svi5snw4i-python3.12-ewmh-0.1.6' from 'daemon'
When evaluating attribute ‘python312Packages.ewmh’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ewmh/default.nix:25:
```
   |
25 |     description = "Implementation of EWMH (Extended Window Manager Hints), based on Xlib";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.mouseinfo.dist:

got build log for '/nix/store/6zj5bj12nbva7mffkp39xapp116qvd8r-python3.12-mouseinfo-0.1.3-dist' from 'daemon'
When evaluating attribute ‘python312Packages.mouseinfo.dist’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mouseinfo/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mouseinfo/default.nix:36:
```
   |
36 |     description = "Application to display XY position and RGB color information for the pixel currently under the mouse. Works on Python 2 and 3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.mouseinfo:

got build log for '/nix/store/pnnj1w8cpwhw0wbj3lf604502sncyw3z-python3.12-mouseinfo-0.1.3' from 'daemon'
When evaluating attribute ‘python312Packages.mouseinfo’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mouseinfo/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mouseinfo/default.nix:36:
```
   |
36 |     description = "Application to display XY position and RGB color information for the pixel currently under the mouse. Works on Python 2 and 3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.py3status.dist:

got build log for '/nix/store/wb2jkq5f78lgzrk4ydazd9dlwjiagaz7-python3.12-py3status-3.58-dist' from 'daemon'
When evaluating attribute ‘python312Packages.py3status.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/py3status/default.nix:71:5:
```
   |
71 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/py3status/default.nix:67:
```
   |
67 |     description = "Extensible i3status wrapper";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.py3status:

got build log for '/nix/store/044wil18khpclmn2mjcryxzp33bjbzh3-python3.12-py3status-3.58' from 'daemon'
When evaluating attribute ‘python312Packages.py3status’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/py3status/default.nix:71:5:
```
   |
71 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/py3status/default.nix:67:
```
   |
67 |     description = "Extensible i3status wrapper";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.pynput.dist:

got build log for '/nix/store/ngwhdd5mw5mqh21ls3zqpn60lsglav8d-python3.12-pynput-1.7.6-dist' from 'daemon'
When evaluating attribute ‘python312Packages.pynput.dist’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynput/default.nix:67:5:
```
   |
67 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynput/default.nix:65:
```
   |
65 |     description = "Library to control and monitor input devices";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.pynput:

got build log for '/nix/store/6k0857pq9npldmmqm4hs3q9z9cl5sczq-python3.12-pynput-1.7.6' from 'daemon'
When evaluating attribute ‘python312Packages.pynput’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynput/default.nix:67:5:
```
   |
67 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynput/default.nix:65:
```
   |
65 |     description = "Library to control and monitor input devices";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.xlib.dist:

got build log for '/nix/store/47pkrr0020b2zz0iycqd1z3zl8dl0yg2-python3.12-xlib-0.33-dist' from 'daemon'
When evaluating attribute ‘python312Packages.xlib.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xlib/default.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/xlib/default.nix:9:3:
```
  |
9 |   python,
  |   ^
```
python312Packages.xlib:

got build log for '/nix/store/9i0wf4360zfiqknq7321pqihal5k8cl5-python3.12-xlib-0.33' from 'daemon'
When evaluating attribute ‘python312Packages.xlib’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xlib/default.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/xlib/default.nix:9:3:
```
  |
9 |   python,
  |   ^
```
xfce.xfce4-dockbarx-plugin:

got build log for '/nix/store/l9hr8vgxfdnfraj4pxpn2rxg5rx5jk3m-xfce4-dockbarx-plugin-0.7.2' from 'daemon'
When evaluating attribute ‘xfce.xfce4-dockbarx-plugin’:
warning: unused-argument
Unused argument: `bash`.
Near pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix:4:3:
```
  |
4 | , bash
  |   ^
```
