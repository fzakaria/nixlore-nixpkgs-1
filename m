From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bombsquad
Date: Fri, 29 Nov 2024 18:42:12 +0000
Message-ID: <360190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360190
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build bombsquad on x86_64
2. hash does not match

## Build log

Build Log
```
BombSquad_Linux_x86_64_1.7.37.tar.gz> trying https://files.ballistica.net/bombsquad/builds/BombSquad_Linux_x86_64_1.7.37.tar.gz
BombSquad_Linux_x86_64_1.7.37.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
BombSquad_Linux_x86_64_1.7.37.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
BombSquad_Linux_x86_64_1.7.37.tar.gz> 100 54.8M  100 54.8M    0     0  27291      0  0:35:08  0:35:08 --:--:-- 39686
error: hash mismatch in fixed-output derivation '/nix/store/205gjcm7407jwx4v86isqykf0i9c63xw-BombSquad_Linux_x86_64_1.7.37.tar.gz.drv':
         specified: sha256-jrExsqaM6uhnKMGPkJJTsKt2Imek+YDI2soSP/kfPj0=
            got:    sha256-aujLYzFcKaW0ff7sRdyJ6SvSQowafWVbmwycQfDQUYY=
error: 1 dependencies of derivation '/nix/store/dnndlnwlkk7kiqwvvgmrk5g9gwjz6hfm-bombsquad-1.7.37.drv' failed to build
```
## Additional context

## Metadata
```
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 25.05 (Warbler), 25.05.20241128.251e822`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/6adv0yxjghqny1ip70j1piib30fkqldg-source`
```
## Notify maintainers

@SyedAhkam
@coffeeispower

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360190
