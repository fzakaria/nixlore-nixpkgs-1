From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.libusb1: 3.0.0 -> 3.1.0
Date: Mon, 30 Oct 2023 01:19:46 +0000
Message-ID: <264278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264278
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Version bump, bug fix release

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change
- [x] Tested basic functionality of all binary files (none)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- electrum
- electrum-grs
- electrum-grs.dist
- electrum.dist

  79 packages built:

- electron-cash
- electron-cash.dist
- electrum-ltc
- electrum-ltc.dist
- ghost
- ghost.dist
- glasgow
- glasgow.dist
- home-assistant-component-tests.androidtv
- hwi (python311Packages.hwi)
- hwi.dist (python311Packages.hwi.dist)
- keepkey_agent (python311Packages.keepkey_agent)
- keepkey_agent.dist (python311Packages.keepkey_agent.dist)
- ledger_agent (python311Packages.ledger_agent)
- ledger_agent.dist (python311Packages.ledger_agent.dist)
- libfx2 (python311Packages.fx2)
- libfx2.dist (python311Packages.fx2.dist)
- nitrokey-app2
- nitrokey-app2.dist
- nrfutil
- nrfutil.dist
- pynitrokey
- pynitrokey.dist
- python310Packages.adb-homeassistant
- python310Packages.adb-homeassistant.dist
- python310Packages.adb-shell
- python310Packages.adb-shell.dist
- python310Packages.androidtv
- python310Packages.androidtv.dist
- python310Packages.firetv
- python310Packages.firetv.dist
- python310Packages.fx2
- python310Packages.fx2.dist
- python310Packages.hwi
- python310Packages.hwi.dist
- python310Packages.keepkey
- python310Packages.keepkey.dist
- python310Packages.keepkey_agent
- python310Packages.keepkey_agent.dist
- python310Packages.ledger_agent
- python310Packages.ledger_agent.dist
- python310Packages.ledgerblue
- python310Packages.ledgerblue.dist
- python310Packages.libusb1
- python310Packages.libusb1.dist
- python310Packages.nfcpy
- python310Packages.nfcpy.dist
- python310Packages.nkdfu
- python310Packages.nkdfu.dist
- python310Packages.trezor
- python310Packages.trezor.dist
- python310Packages.trezor_agent
- python310Packages.trezor_agent.dist
- python311Packages.adb-homeassistant
- python311Packages.adb-homeassistant.dist
- python311Packages.adb-shell
- python311Packages.adb-shell.dist
- python311Packages.androidtv
- python311Packages.androidtv.dist
- python311Packages.firetv
- python311Packages.firetv.dist
- python311Packages.keepkey
- python311Packages.keepkey.dist
- python311Packages.ledgerblue
- python311Packages.ledgerblue.dist
- python311Packages.libusb1
- python311Packages.libusb1.dist
- python311Packages.nfcpy
- python311Packages.nfcpy.dist
- python311Packages.nkdfu
- python311Packages.nkdfu.dist
- trezorctl (python311Packages.trezor)
- trezorctl.dist (python311Packages.trezor.dist)
- trezor_agent (python311Packages.trezor_agent)
- trezor_agent.dist (python311Packages.trezor_agent.dist)
- sparrow
- sparrow-unwrapped
- steamcontroller
- steamcontroller.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264278
base-commit: 680307e5fb112ab48b5248453bce2b54d83e4e40
