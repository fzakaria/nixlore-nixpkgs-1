From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use getLib when accessing clang / libclang / stdenv.cc.cc
Date: Thu, 07 Nov 2024 10:37:43 +0000
Message-ID: <354197.c2461888560@nixpkgs.nixlore.dev>
In-Reply-To: <354197@nixpkgs.nixlore.dev>
References: <354197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354197#issuecomment-2461888560
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- planetary_annihilation

  :white_check_mark: 1 package built:

- vimPluginsUpdater

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- vimPluginsUpdater
```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A planetary_annihilation
these 2 derivations will be built:
  /nix/store/hvgri7gjcaiq98s09v2bim2768qzs21q-PA_Linux_62857.tar.bz2.drv
  /nix/store/qk2yy0g9ipplj8fbkrc03mqabn7c0ak3-planetary-annihalation-62857.drv
building '/nix/store/hvgri7gjcaiq98s09v2bim2768qzs21q-PA_Linux_62857.tar.bz2.drv'...

***
This file has to be downloaded manually via nix-prefetch-url.
***
```
