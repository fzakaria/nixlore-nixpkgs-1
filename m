From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nwg-dock-hyprland hash mismatch in fixed-output derivation
Date: Mon, 13 Jan 2025 14:02:11 +0000
Message-ID: <373457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373457
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce

Steps to reproduce the behavior:

1. build [nwg-dock-hyprland](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nwg-dock)

## Build log

Build Log
```
building the system configuration...
warning: Git tree '/home/lulu/nixos-config' is dirty
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
error: hash mismatch in fixed-output derivation '/nix/store/8xjvnvzqr7c41zv6ccb64r2pdbcamikm-source.drv':
         specified: sha256-MujQMrqyxKl32cIzy7JHDeUIDEqDzFp6mr7pM3y9xng=
            got:    sha256-IKdXH2UK2CBZTHY8c9eN6JSbqsF4OpIHYH14XEKyrM0=
error: 1 dependencies of derivation '/nix/store/hycdyyxzngvkpgldg6hg753yjdmy249s-nwg-dock-hyprland-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mbd587q1g6gwn9pd9qalkzn8wixdmfma-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i4b2ggxysdj7jnvr3xf19clcwvqxrwb2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7g1xbzzyhn7xirdpzgqdl6pmy474sgvc-unit-home-manager-lulu.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlf7danz3a8lsrkvx2z3y1x2h1jc5lfv-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/znmf7qm54prh4i3xfvhy2mgvlwf43mna-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w5n9j8b1nq303r3nqpm2y0s3s3w64qpx-nixos-system-hp-25.05.20250108.4bc9c90.drv' failed to build
```
and
```
error: hash mismatch in fixed-output derivation '/nix/store/m8l4ipaga9ipf576q839xcwnyghmsgk1-nwg-dock-hyprland-0.4.2-go-modules.drv':
         specified: sha256-cAfKmcBf2hu3eP6a4ELEeNyPOYXi3chLkbHKFks14I0=
            got:    sha256-ZUk3Pust9+Ei7s4ArNtTqBIWhxlzFjXcmDePBUYCaEU=
error: 1 dependencies of derivation '/nix/store/xy7i5dh55vimfrf
```
## Additional context
Just the wrong hash :D

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250103.a278711`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/ndliyv9wgywibbj3wyqiwwx4i7snzyxb-source`

## Notify maintainers
@aleksana

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373457
