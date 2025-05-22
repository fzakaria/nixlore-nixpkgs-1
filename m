From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.29.4 -> 2.30.1
Date: Thu, 22 May 2025 20:54:22 +0000
Message-ID: <406060.c2902546262@nixpkgs.nixlore.dev>
In-Reply-To: <406060@nixpkgs.nixlore.dev>
References: <406060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406060#issuecomment-2902546262
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406060`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15196433105

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406060-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a76vm4mfz46hhyrv9hvl2lyp6ybczamj-dua-2.30.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406060-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/31sd9xhlj8a6assc2cznhwhfhydc99na-dua-2.30.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406060-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hf2xsffkskb28g304xr5n9v2azsnhxim-dua-2.30.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
