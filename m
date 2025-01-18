From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] jupyter updates 2025-01-18
Date: Sat, 18 Jan 2025 09:01:34 +0000
Message-ID: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- python312Packages.jupyter-events: add teams.jupyter.members as maintainers

- python312Packages.pycrdt-websocket: 0.15.1 -> 0.15.3
Diff: https://github.com/jupyter-server/pycrdt-websocket/compare/refs/tags/v0.15.1...v0.15.3
Changelog: https://github.com/jupyter-server/pycrdt-websocket/blob/refs/tags/v0.15.3/CHANGELOG.md

- python312Packages.notebook: 7.2.2 -> 7.3.2
Changelog: https://github.com/jupyter/notebook/blob/v7.3.2/CHANGELOG.md

- python312Packages.nbmake: 1.5.4 -> 1.5.5
Diff: https://github.com/treebeardtech/nbmake/compare/refs/tags/v1.5.4...v1.5.5
Changelog: https://github.com/treebeardtech/nbmake/releases/tag/v1.5.5

- python312Packages.nbconvert: 7.16.4 -> 7.16.5
Changelog: https://github.com/jupyter/nbconvert/blob/v7.16.5/CHANGELOG.md

- python312Packages.nbclient: 0.10.0 -> 0.10.2
Diff: https://github.com/jupyter/nbclient/compare/refs/tags/v0.10.0...v0.10.2

- python312Packages.nbclassic: 1.1.0 -> 1.2.0

- python312Packages.marimo: 0.10.9 -> 0.10.14
Changelog: https://github.com/marimo-team/marimo/releases/tag/0.10.14

- python312Packages.livelossplot: 0.5.5 -> 0.5.6
Diff: https://github.com/stared/livelossplot/compare/v0.5.5...v0.5.6

- python312Packages.jupyterlab: 4.2.5 -> 4.3.4
Changelog: https://github.com/jupyterlab/jupyterlab/blob/v4.3.4/CHANGELOG.md

- python312Packages.jupyterhub-ldapauthenticator: 2.0.1 -> 2.0.2
Diff: https://github.com/jupyterhub/ldapauthenticator/compare/refs/tags/2.0.1...2.0.2
Changelog: https://github.com/jupyterhub/ldapauthenticator/blob/2.0.2/CHANGELOG.md

- python312Packages.jupyter-server: 2.14.2 -> 2.15.0
Changelog: https://github.com/jupyter-server/jupyter_server/blob/v2.15.0/CHANGELOG.md

- python312Packages.jupyter-events: 0.10.0 -> 0.11.0
Diff: https://github.com/jupyter/jupyter_events/compare/refs/tags/v0.10.0...v0.11.0
Changelog: https://github.com/jupyter/jupyter_events/releases/tag/v0.11.0

- python312Packages.jupysql: 0.10.16 -> 0.10.17
Diff: https://github.com/ploomber/jupysql/compare/refs/tags/0.10.16...0.10.17
Changelog: https://github.com/ploomber/jupysql/blob/0.10.17/CHANGELOG.md

- python312Packages.bash-kernel: 0.9.3 -> 0.10.0
Changelog: https://github.com/takluyver/bash_kernel/releases/tag/0.10.0

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
Changelog: https://github.com/takluyver/bash_kernel/releases/tag/0.10.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374760
base-commit: 200d65e6d29746058085cb6a97e8df35c330ea09
