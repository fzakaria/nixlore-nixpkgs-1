From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] emacs: update elisp packages
Date: Sun, 09 Feb 2025 18:01:02 +0000
Message-ID: <380689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380689
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- emacs-overlay commit: 3e35634650753a5644cf07148cf49df1f023efce
- [hydra](https://hydra.nix-community.org/eval/262957?filter=x86_64-linux.unstable.packages.)
- new failed builds:
  - [X] [emacs-lsp-bridge-0-unstable-2025-01-22](https://hydra.nix-community.org/build/3084648) unrelated: a non-elisp dependency failed
  - [x] [emacs-lsp-dart-20241114.2005](https://hydra.nix-community.org/build/3135524)
  - [x] [emacs-lsp-java-20240524.2207](https://hydra.nix-community.org/build/3135311)
  - [x] [emacs-lsp-metals-20250102.1828](https://hydra.nix-community.org/build/3133924)
  - [x] [emacs-mos-mode-20221209.1353](https://hydra.nix-community.org/build/3135007)
  - [x] [emacs-dap-mode-20250131.1624](https://hydra.nix-community.org/build/3135271)
  - [X] [emacs-gams-ac-20180423.926](https://hydra.nix-community.org/build/3081096) fixed by https://github.com/NixOS/nixpkgs/pull/381976
  - [x] [emacs-magit-delta-20220125.50](https://hydra.nix-community.org/build/3134403)
  - [x] [emacs-magit-svn-20220314.1451](https://hydra.nix-community.org/build/3134861)
  - [X] [emacs-poly-gams-20240812.1540](https://hydra.nix-community.org/build/3101532) fixed by https://github.com/NixOS/nixpkgs/pull/381976

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380689
base-commit: 1cf383347c9bac70e37ef64a89446ee013e7d70b
