From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] rstudio: 2023.09.0+463 -> 2023.12.0+369
Date: Wed, 20 Dec 2023 13:54:45 +0000
Message-ID: <275649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275649
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a draft PR because I tried upgrading to the latest version of RStudio, but there seems to be an issue with CMake. See next message with the error message.

- Upgraded to current version (2023.12.0+369 "Ocean Storm"): commits https://github.com/b-rodrigues/nixpkgs/commit/6919a0a7295a6795c9ac0e20ec434b747fdba217 and https://github.com/b-rodrigues/nixpkgs/commit/1f1623bc18b9f946c0dcb7e0bd0d529c6909ccb5
- Upgraded boost version (from 1.81 to 1.83): commits https://github.com/b-rodrigues/nixpkgs/commit/5a9439f74a50196f3cf256d9af176b202a3880ca and https://github.com/b-rodrigues/nixpkgs/commit/872395a585473a0415b0a74262e60af309ba4537  This was needed because using boost at version 1.81 resulted in error indicating that this release of boost was too old.
- Updated use-system-node-patch: commits https://github.com/b-rodrigues/nixpkgs/commit/03ba137ae564eed4c8517bb66187d79687ff19eb , https://github.com/b-rodrigues/nixpkgs/commit/d66f51d9db7d9e0cf88a5ec8af6dde8d0da85df7 and https://github.com/b-rodrigues/nixpkgs/commit/123bd723cfd9e90c3fced89fc228445a5fac3368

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275649
base-commit: 42841c10e5967007541bbf23423b216882923940
