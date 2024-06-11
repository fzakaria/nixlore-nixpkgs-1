From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Obsidian
Date: Tue, 11 Jun 2024 13:46:20 +0000
Message-ID: <319068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319068
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *Obsidian*

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/3h85946vxpk5npnaqwd9fhcnl3dx3qbf-obsidian-1.6.3.tar.gz.drv':
         specified: sha256-Eq2cUXjp0XdVeR4t3oG2DUtsKOp3e3nPMMhznUc4BmE=
            got:    sha256-ho8E2Iq+s/w8NjmxzZo/y5aj3MNgbyvIGjk3nSKPLDw=
error: 1 dependencies of derivation '/nix/store/mw3s597jmh5vj246zv4a5j5ryd0js647-obsidian-1.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0hrzz3ysa17pzrbr02h7gv5f86cq1g97-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2z273dbkpwlzcckbbxfjlrf7zv6m474w-nixos-system-nixos-24.11.20240609.c7b821b.drv' failed to build
```
### Additional context

On nixpkgs unstable. Firstly encountered ten minutes ago or something.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319068
