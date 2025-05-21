From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nerd-font-patcher: 3.3.0 -> 3.4.0
Date: Wed, 21 May 2025 23:50:15 +0000
Message-ID: <409580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409580
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`changelog.md`](https://github.com/ryanoasis/nerd-fonts/blob/v3.4.0/changelog.md):

> ## v3.4.0
>
> Easter Release without Eggs
>
> Mainly a font update release. No surprises here (we hope).
>
> ### Breaking
>  - Remove patcher option `--use-single-width-glyphs` (use `-s` or `--mono` instead)
>
> ### Icons
>  - Add new CSS icon @skoch13 ryanoasis/nerd-fonts#1762
>  - Manually optimize many Devicon icons ryanoasis/nerd-fonts#1779
>
> ### Features
>  - Add possibility to create single width icons without touching existing glyphs ryanoasis/nerd-fonts#1773
>  - Add possibility to manually set target cell size (`--cell`) ryanoasis/nerd-fonts#1773
>  - The patched fonts in `otf` format are now much smaller (comparable to `ttf`) ryanoasis/nerd-fonts#1851
>  - Intermediate icon storage is not rounded anymore ryanoasis/nerd-fonts#1849
>
> ### Bugs and improvements
>  - Fix few missing new Devicons @hasecilu ryanoasis/nerd-fonts#1768
>  - Fix glitches in Devicon icons ryanoasis/nerd-fonts#1779
>  - Fix self-patching on Windows ryanoasis/nerd-fonts#1761
>  - Fix handling of some glyphs in `Nerd Font Propo` and `SymbolsOnly` ryanoasis/nerd-fonts#1852

Closes #409578.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409580
base-commit: 0c823cb1fdebf87f80c29e4cc1a122e2a6f484d5
