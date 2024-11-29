From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tonelib-noisereducer hash mismatch
Date: Fri, 29 Nov 2024 18:43:45 +0000
Message-ID: <360191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360191
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build tonelib-noisereducer
2. there is a hash mismatch

## Build log

Build Log
```
ToneLib-NoiseReducer-amd64.deb> trying https://tonelib.net/download/221222/ToneLib-NoiseReducer-amd64.deb
ToneLib-NoiseReducer-amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
ToneLib-NoiseReducer-amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
ToneLib-NoiseReducer-amd64.deb> 100   208  100   208    0     0    451      0 --:--:-- --:--:-- --:--:--   451
ToneLib-NoiseReducer-amd64.deb> 100  501k  100  501k    0     0  25116      0  0:00:20  0:00:20 --:--:-- 29003
error: hash mismatch in fixed-output derivation '/nix/store/y2lsclca6hjn1lmnbj44iz3icy8n6sv5-ToneLib-NoiseReducer-amd64.deb.drv':
         specified: sha256-27JuFVmamIUUKRrpjlsE0E6x+5X9RutNGPiDf5dxitI=
            got:    sha256-+GjfcBrTNXLP7aSTmsnCgE2VQIaPFVp/WO9dcHeDTjM=
error: 1 dependencies of derivation '/nix/store/dqbw5lrnr3bjg51sxq7gy305dh5akmw8-tonelib-noisereducer-1.2.0.drv' failed to build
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
@orivej

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360191
