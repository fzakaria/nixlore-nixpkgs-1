From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: motif
Date: Sun, 07 Apr 2024 22:59:18 +0000
Message-ID: <302449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302449
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build motif

### Build log

output of `nix log /nix/store/7m27hlg1wdymiqf22drbdwcqh7jk9j5d-motif-2.3.8.drv | sed  -e 's/\x1b\[[0-9;]*m//g'` (to remove color codes)
https://gist.github.com/cbarrett/302fb8409beaa8a36a8206ce9c77ba0a

### Additional context

I'm on Mac OS 12.7.2, with Xcode 14.2. FWIW my ultimate goal was to build snd, which is how I noticed motif failing.

### Notify maintainers

@alyssais @trofi

### Metadata
```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(cbarrett): `"darwin, nixpkgs-23.11-darwin"`
 - nixpkgs: `/Users/cbarrett/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302449
