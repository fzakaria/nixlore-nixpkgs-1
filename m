From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libabw: fix build after libxml2 update
Date: Mon, 22 Jul 2024 21:40:51 +0000
Message-ID: <329254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329254
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

libabw requires zlib, which was previously but no longer propagated by libxml2. Fixes build failure on staging-next https://github.com/NixOS/nixpkgs/pull/328673

https://hydra.nixos.org/build/266918370/nixlog/1/tail

(see https://github.com/NixOS/nixpkgs/pull/328956 for a _very_ similar PR :slightly_smiling_face: )

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  * NOTE: `libabw` is a dependency of `libreoffice` which is quite chonky..
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329254
base-commit: 60e9cffe2cb6853131a9a640718c5ef3447a0822
