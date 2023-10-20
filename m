From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodi.packages.netflix: 1.20.2 -> 1.22.3
Date: Fri, 20 Oct 2023 10:27:07 +0000
Message-ID: <262261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262261
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.20.3
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.20.4
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.20.5
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.20.6
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.20.7
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.20.8
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.21.0
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.22.0
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.22.1
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.22.2
- https://github.com/CastagnaIT/plugin.video.netflix/releases/tag/v1.22.3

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262261
base-commit: f22fdce31b752f2fe308cbf784bb211b4d650a9a
