From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.pyserial-asyncio-fast: 0.12 -> 0.13
Date: Sat, 06 Jul 2024 10:32:53 +0000
Message-ID: <325010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
https://github.com/bdraco/pyserial-asyncio-fast/compare/0.12...0.13

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  37 packages built:

- home-assistant-component-tests.elkm1
- home-assistant-component-tests.homeassistant_green
- home-assistant-component-tests.homeassistant_hardware
- home-assistant-component-tests.homeassistant_sky_connect
- home-assistant-component-tests.homeassistant_yellow
- home-assistant-component-tests.opentherm_gw
- home-assistant-component-tests.otbr
- home-assistant-component-tests.rainforest_raven
- home-assistant-component-tests.upb
- home-assistant-component-tests.velbus
- home-assistant-component-tests.zha
- python311Packages.aioraven
- python311Packages.aioraven.dist
- python311Packages.elkm1-lib
- python311Packages.elkm1-lib.dist
- python311Packages.pyotgw
- python311Packages.pyotgw.dist
- python311Packages.pyserial-asyncio-fast
- python311Packages.pyserial-asyncio-fast.dist
- python311Packages.upb-lib
- python311Packages.upb-lib.dist
- python311Packages.velbus-aio
- python311Packages.velbus-aio.dist
- python312Packages.aioraven
- python312Packages.aioraven.dist
- python312Packages.elkm1-lib
- python312Packages.elkm1-lib.dist
- python312Packages.pyotgw
- python312Packages.pyotgw.dist
- python312Packages.pyserial-asyncio-fast
- python312Packages.pyserial-asyncio-fast.dist
- python312Packages.upb-lib
- python312Packages.upb-lib.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python312Packages.zha
- python312Packages.zha.dist

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  37 packages built:

- home-assistant-component-tests.elkm1
- home-assistant-component-tests.homeassistant_green
- home-assistant-component-tests.homeassistant_hardware
- home-assistant-component-tests.homeassistant_sky_connect
- home-assistant-component-tests.homeassistant_yellow
- home-assistant-component-tests.opentherm_gw
- home-assistant-component-tests.otbr
- home-assistant-component-tests.rainforest_raven
- home-assistant-component-tests.upb
- home-assistant-component-tests.velbus
- home-assistant-component-tests.zha
- python311Packages.aioraven
- python311Packages.aioraven.dist
- python311Packages.elkm1-lib
- python311Packages.elkm1-lib.dist
- python311Packages.pyotgw
- python311Packages.pyotgw.dist
- python311Packages.pyserial-asyncio-fast
- python311Packages.pyserial-asyncio-fast.dist
- python311Packages.upb-lib
- python311Packages.upb-lib.dist
- python311Packages.velbus-aio
- python311Packages.velbus-aio.dist
- python312Packages.aioraven
- python312Packages.aioraven.dist
- python312Packages.elkm1-lib
- python312Packages.elkm1-lib.dist
- python312Packages.pyotgw
- python312Packages.pyotgw.dist
- python312Packages.pyserial-asyncio-fast
- python312Packages.pyserial-asyncio-fast.dist
- python312Packages.upb-lib
- python312Packages.upb-lib.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python312Packages.zha
- python312Packages.zha.dist

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325010
base-commit: 7c865650d3103f5c76857b946e6ed37f9922465d
