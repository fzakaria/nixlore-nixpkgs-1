From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] emacs: bump elisp packages
Date: Wed, 09 Jul 2025 14:29:33 +0000
Message-ID: <423799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423799
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- emacs-overlay commit: 5a64a848253e773d14dffe72e95bf302932e6d02
- [hydra](https://hydra.nix-community.org/eval/504466?filter=x86_64-linux.unstable.packages.)
- new failed toplevel builds:
  - [x] [emacs-casual-avy-20241217.1931](https://hydra.nix-community.org/build/6419232)
  - [x] [emacs-casual-suite-20241022.3](https://hydra.nix-community.org/build/6419234)
  - [x] [emacs-casual-symbol-overlay-20241021.2358](https://hydra.nix-community.org/build/6419233)
  - [x] [emacs-casual-20250707.2046](https://hydra.nix-community.org/build/6419231): reported to https://github.com/kickingvegas/casual/issues/262
  - [X] [emacs-daselt-20250627.1245](https://hydra.nix-community.org/build/6364455)
  - [x] [emacs-doom-modeline-now-playing-20250707.950](https://hydra.nix-community.org/build/6417920): reported in https://github.com/elken/doom-modeline-now-playing/issues/5
  - [X] [emacs-git-commit-insert-issue-20230512.1416](https://hydra.nix-community.org/build/6410023)
  - [X] [emacs-gitlab-pipeline-20241101.356](https://hydra.nix-community.org/build/6410025)
  - [X] [emacs-gnosis-20250702.651](https://hydra.nix-community.org/build/6390123)
  - [X] [emacs-magit-gitlab-20240707.1506](https://hydra.nix-community.org/build/6410212)
  - [X] [emacs-vc-jj-0.3](https://hydra.nix-community.org/build/6297036)
  - [X] [emacs-graphviz-dot-mode-20250708.1125](https://hydra.nix-community.org/build/6420632)
  - [x] [emacs-vdirel-20230906.1844](https://hydra.nix-community.org/build/6420779): reported in https://github.com/pinoaffe/org-vcard/issues/49

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423799
base-commit: ef4c7277c17fb9e261959375af5ea25b5cf27c85
