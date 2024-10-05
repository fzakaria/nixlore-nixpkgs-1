From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] apko: 0.14.1 -> 0.19.1, fix go tests
Date: Sat, 05 Oct 2024 13:30:59 +0000
Message-ID: <346667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346667
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/chainguard-dev/apko/releases/tag/v0.19.1
- https://github.com/chainguard-dev/apko/releases/tag/v0.19.0
- https://github.com/chainguard-dev/apko/releases/tag/v0.18.1
- https://github.com/chainguard-dev/apko/releases/tag/v0.18.0
- https://github.com/chainguard-dev/apko/releases/tag/v0.17.0
- https://github.com/chainguard-dev/apko/releases/tag/v0.16.0
- https://github.com/chainguard-dev/apko/releases/tag/v0.15.0
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.9
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.8
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.7
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.6
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.5
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.4
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.3
- https://github.com/chainguard-dev/apko/releases/tag/v0.14.2
- diff: https://github.com/chainguard-dev/apko/compare/v0.14.1...v0.19.1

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346667
base-commit: e6413a416f98f56edeb18fd0bc04317c514f78fe
