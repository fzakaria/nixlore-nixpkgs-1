From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mosh
Date: Fri, 18 Oct 2024 04:44:02 +0000
Message-ID: <349449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349449
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build mosh

### Build log

<https://gist.github.com/Samasaur1/73a8f81618835b9e78f1b8603ab7f437>

This gist contains the log (in "mosh log", and I also reran the build with `--keep-failed` and uploaded the `config.log` file referenced by the build log.

### Additional context

`mosh` builds fine on x86_64-linux. I don't have an `aarch64-linux` machine to test.

It fails on `x86_64-darwin`, with what looks like the same error.

### Notify maintainers

@skeuchel

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/0az17ihialzgdlg2r9jinzmh23dka8qz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349449
