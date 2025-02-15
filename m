From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] jupyter updates 2025-02-15
Date: Sat, 15 Feb 2025 01:09:05 +0000
Message-ID: <382180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382180
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python312Packages.nbconvert: 7.16.5 -> 7.16.6
Changelog: https://github.com/jupyter/nbconvert/blob/v7.16.6/CHANGELOG.md

python312Packages.marimo: 0.10.14 -> 0.11.5
Changelog: https://github.com/marimo-team/marimo/releases/tag/0.11.5

python312Packages.jupytext: 1.16.6 -> 1.16.7
Diff: https://github.com/mwouts/jupytext/compare/refs/tags/v1.16.6...v1.16.7

Changelog: https://github.com/mwouts/jupytext/blob/v1.16.7/CHANGELOG.md

python312Packages.jupyterlab-git: 0.50.2 -> 0.51.0
Changelog: https://github.com/jupyterlab/jupyterlab-git/blob/v0.51.0/CHANGELOG.md

python312Packages.jupyterlab: 4.3.4 -> 4.3.5
Changelog: https://github.com/jupyterlab/jupyterlab/blob/v4.3.5/CHANGELOG.md

python312Packages.jupyter-events: 0.11.0 -> 0.12.0
Diff: https://github.com/jupyter/jupyter_events/compare/refs/tags/v0.11.0...v0.12.0

Changelog: https://github.com/jupyter/jupyter_events/releases/tag/v0.12.0

python312Packages.dockerspawner: 13.0.0 -> 14.0.0
Changelog: https://github.com/jupyterhub/dockerspawner/blob/14.0.0/docs/source/changelog.md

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382180
base-commit: 3172620e995ea5040fc99d4441d41fa225921e04
