From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: microsoft-identity-broker
Date: Fri, 29 Nov 2024 20:52:09 +0000
Message-ID: <360224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360224
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build microsoft-identity-broker

## Build log

Build Log
```
microsoft-identity-broker_2.0.1_amd64.deb> trying https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_2.0.1_amd64.deb
microsoft-identity-broker_2.0.1_amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
microsoft-identity-broker_2.0.1_amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
microsoft-identity-broker_2.0.1_amd64.deb> 100 80.5M  100 80.5M    0     0  4383k      0  0:00:18  0:00:18 --:--:-- 4650k
error: hash mismatch in fixed-output derivation '/nix/store/nk69q4s20hihbhf0vp7wbchq0x1kvsrc-microsoft-identity-broker_2.0.1_amd64.deb.drv':
         specified: sha256-I4Q6ucT6ps8/QGiQTNbMXcKxq6UMcuwJ0Prcqvov56M=
            got:    sha256-v/FxtdvRaUHYqvFSkJIZyicIdcyxQ8lPpY5rb9smnqA=
error: 1 dependencies of derivation '/nix/store/41181qny2gah27rf1blnnj8agi2bhxvf-microsoft-identity-broker-2.0.1.drv' failed to build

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
@rhysmdnz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360224
