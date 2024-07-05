From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/4]_mypy:_1.10.0_=E2=86=92_1.10.1?=
Date: Fri, 05 Jul 2024 17:24:34 +0000
Message-ID: <324867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324867
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In `mypy`:
- add `passthru.updateScript`
  otherwise, automatic update (with `update.nix`) did not work
- update to [v1.10.1](https://github.com/python/mypy/compare/v1.10.0...v1.10.1)
  backports an error-reporting bugfix

In `cwltool` and `python3Packages.schema-salad`, fix the version constraint of the `mypy` dependency.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested `mypy.passthru.tests`, i.e. `nixosTests.nixos-test-driver`
- [x] Tested compilation of all affected packages using `nixpkgs-review`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  ran `mypy` under CPython 3.12, on a Python project I was just working on, it reports the same output
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324867
base-commit: feb2849fdeb70028c70d73b848214b00d324a497
