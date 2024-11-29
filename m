From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ToneLib-Metal hash mismatch
Date: Fri, 29 Nov 2024 18:47:50 +0000
Message-ID: <360192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360192
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build ToneLib-Metal
2. there is a hash mismatch of the source

## Build log

Build Log
```
> nbi tonelib-metal
ToneLib-Metal-amd64.deb> trying https://tonelib.net/download/221222/ToneLib-Metal-amd64.deb
ToneLib-Metal-amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
ToneLib-Metal-amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
ToneLib-Metal-amd64.deb> 100   208  100   208    0     0    443      0 --:--:-- --:--:-- --:--:--   443
ToneLib-Metal-amd64.deb> 100  501k  100  501k    0     0  26375      0  0:00:19  0:00:19 --:--:-- 18959
error: hash mismatch in fixed-output derivation '/nix/store/1bgg6c4y9wdmd1adbixhxbrvz209qjkg-ToneLib-Metal-amd64.deb.drv':
         specified: sha256-G80EKAsXomdk8GsnNyvjN8shz3YMKhqdWWYyVB7xTsU=
            got:    sha256-+GjfcBrTNXLP7aSTmsnCgE2VQIaPFVp/WO9dcHeDTjM=
error: 1 dependencies of derivation '/nix/store/d5yw945nvb052y2s1h4icxpfqkj6c8ng-tonelib-metal-1.2.6.drv' failed to build
```
## Additional context

## Metadata

> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 25.05 (Warbler), 25.05.20241128.251e822`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/6adv0yxjghqny1ip70j1piib30fkqldg-source`

## Notify maintainers
@dan4ik605743

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360192
