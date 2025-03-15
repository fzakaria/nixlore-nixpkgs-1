From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] liblsl, python3.pkgs.pylsl: minor fixes
Date: Sat, 15 Mar 2025 01:58:14 +0000
Message-ID: <389995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389995
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `liblsl`, `python3.pkgs.pylsl`: remove `meta.mainProgram`
  [`mainProgram`] must be the name of a program the derivation ships under `bin/`, see [`lib.getExe`] ;
- `liblsl`: add `updateScript`, to help @r-ryantm keep this up-to-date
  `pylsl` shouldn't need an update script, as Repology presumably gets up-to-date versions from PyPI.

[`mainProgram`]: https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram
[`lib.getExe`]: https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.meta.getExe

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/389995
base-commit: a17b3fe5a72d0eb137b95f74a84cff6a7eee0af5
