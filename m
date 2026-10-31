From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-netapp: 16.0.0 -> 19.1.0
Date: Sat, 31 Oct 2026 04:50:24 +0000
Message-ID: <518565.c6539216944@nixpkgs.nixlore.dev>
In-Reply-To: <518565@nixpkgs.nixlore.dev>
References: <518565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518565#issuecomment-6539216944
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031045024.QV-cYA14q-Imece34oxFT35eja2ydGmJHaHy9Fd8AR0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 518565`
Commit: [`e82aca88d17808c9f24789025c8c38d171d028fc`](https://github.com/NixOS/nixpkgs/commit/e82aca88d17808c9f24789025c8c38d171d028fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e82aca88d17808c9f24789025c8c38d171d028fc..pull/518565/head))
Merge: [`0152dc00c559d56bcd6ab48262de19f38e02a235`](https://github.com/NixOS/nixpkgs/commit/0152dc00c559d56bcd6ab48262de19f38e02a235)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41168869378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1n7qz8fphs3qzq08xpbydjhnb07bbmp4-python3.14-azure-mgmt-netapp-18.0.0-dist \
  /nix/store/a1x93a75vd9aa79a4yivfmabkx6dvigd-python3.14-azure-mgmt-netapp-18.0.0 \
  /nix/store/9x97kz3l9zhpan8dg4jgcd810ldk54kf-python3.13-azure-mgmt-netapp-18.0.0 \
  /nix/store/5zimp8jxxy8fh6rdq13dm869ypcpzfr5-python3.13-azure-mgmt-netapp-18.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phavxc11ss2772lg8g7dnvj7wa6gna18-python3.14-azure-mgmt-netapp-18.0.0-dist \
  /nix/store/hv4242hd155h21y0xqpypbfriq46ii6j-python3.13-azure-mgmt-netapp-18.0.0-dist \
  /nix/store/vkxhkri667i4r4qla1j83kdg9znrrkki-python3.13-azure-mgmt-netapp-18.0.0 \
  /nix/store/b736ybyv7mq4566j6nx840slpk3wx31s-python3.14-azure-mgmt-netapp-18.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhy80q32y4b5q74pjfmxdhn1w5byshfn-python3.13-azure-mgmt-netapp-18.0.0 \
  /nix/store/gc0x7wrdwlf34f2wwhqv4vgi13s8kl49-python3.14-azure-mgmt-netapp-18.0.0 \
  /nix/store/asxx76gzydhqh0z27fbidd7gq6dn4xfl-python3.14-azure-mgmt-netapp-18.0.0-dist \
  /nix/store/n92bmqf3nvl7q5s782y0hdd5i90dbzc9-python3.13-azure-mgmt-netapp-18.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-netapp
- python314Packages.azure-mgmt-netapp
