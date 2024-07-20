From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.{pyqt3d, pychart}: 5.15.6 -> 5.15.7, python3Packages.pyqtdatavisualization: 5.15.5 -> 5.15.6
Date: Sat, 20 Jul 2024 09:16:02 +0000
Message-ID: <328623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328623
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Patch releases.
* https://pypi.org/project/PyQt3D/#history
* https://pypi.org/project/PyQtChart/#history
* https://pypi.org/project/PyQtDataVisualization/#history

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- python311Packages.pyqt3d
- python311Packages.pyqt3d.dev
- python311Packages.pyqt3d.dist
- python311Packages.pyqt5-stubs
- python311Packages.pyqt5-stubs.dist
- python311Packages.pyqtchart
- python311Packages.pyqtchart.dev
- python311Packages.pyqtchart.dist
- python311Packages.pyqtdatavisualization
- python311Packages.pyqtdatavisualization.dev
- python311Packages.pyqtdatavisualization.dist
- python312Packages.pyqt3d
- python312Packages.pyqt3d.dev
- python312Packages.pyqt3d.dist
- python312Packages.pyqt5-stubs
- python312Packages.pyqt5-stubs.dist
- python312Packages.pyqtchart
- python312Packages.pyqtchart.dev
- python312Packages.pyqtchart.dist
- python312Packages.pyqtdatavisualization
- python312Packages.pyqtdatavisualization.dev
- python312Packages.pyqtdatavisualization.dist

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328623
base-commit: 6e14bbce7bea6c4efd7adfa88a40dac750d80100
