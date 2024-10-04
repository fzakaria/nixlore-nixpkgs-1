From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chore: bump zed-editor to v0.155.2
Date: Fri, 04 Oct 2024 16:01:57 +0000
Message-ID: <346458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346458
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#346456

## Things done

Changed the version of the package to `0.155.2` and updated hash by fetching with `nix-prefetch-git https://github.com/zed-industries/zed/ v0.155.2`
```
[nix-shell:~]$ nix-prefetch-git https://github.com/zed-industries/zed/ v0.155.2
Initialized empty Git repository in /tmp/git-checkout-tmp-WkgaOhOL/zed/.git/
remote: Enumerating objects: 3026, done.
remote: Counting objects: 100% (3026/3026), done.
remote: Compressing objects: 100% (2533/2533), done.
remote: Total 3026 (delta 475), reused 1709 (delta 319), pack-reused 0 (from 0)
Receiving objects: 100% (3026/3026), 12.64 MiB | 7.76 MiB/s, done.
Resolving deltas: 100% (475/475), done.
From https://github.com/zed-industries/zed
 * tag               v0.155.2   -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 77175bfe6675f76f1b926f7e571055b6c0cc386a
path is /nix/store/nni5hl397vb23m894nnngn5y6hlnpa6l-zed
git human-readable version is -- none --
Commit date is 2024-10-02 11:03:39 -0400
hash is 1zz2kf69slsyd2i2vcs1yy373671lkg5dcsj2j0qanks5yrmj9j2
{
  "url": "https://github.com/zed-industries/zed/",
  "rev": "77175bfe6675f76f1b926f7e571055b6c0cc386a",
  "date": "2024-10-02T11:03:39-04:00",
  "path": "/nix/store/nni5hl397vb23m894nnngn5y6hlnpa6l-zed",
  "sha256": "1zz2kf69slsyd2i2vcs1yy373671lkg5dcsj2j0qanks5yrmj9j2",
  "hash": "sha256-QiZZsy96WoWBFFKzVt6k4ZhxhvdBsy2iaF5TnYyb4v8=",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```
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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346458
base-commit: 27e30d177e57d912d614c88c622dcfdb2e6e6515
