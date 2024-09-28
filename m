From: "charB66" <charB66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Exegol update 4.3.1 to 4.3.8
Date: Sat, 28 Sep 2024 13:39:30 +0000
Message-ID: <345103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345103
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updating to the latest version - 4.3.8 - from PyPi.

**Note: I had to change the `pname` to `exegol` instead of `Exegol` because the source distribution link change from `https://files.pythonhosted.org/...SNIP.../==>E<==xegol-*.*.*.tar.gz` to `https://files.pythonhosted.org/..SNIP.../==>e<==xegol-*.*.*.tar.gz`**

## Things done

- Built on platform(s)
    - [x]  x86_64-linux
    - [ ]  aarch64-linux
    - [ ]  x86_64-darwin
    - [ ]  aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
    - [ ]  `sandbox = relaxed`
    - [ ]  `sandbox = true`
- [ ]  Tested, as applicable:
    - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
    - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
    - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ]  Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x]  Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
    - [ ]  (Package updates) Added a release notes entry if the change is major or breaking
    - [ ]  (Module updates) Added a release notes entry if the change is significant
    - [ ]  (Module addition) Added a release notes entry if adding a new NixOS module
- [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/345103
base-commit: 8959c26660441f0b6253efb8133d0d67eee2ecd9
