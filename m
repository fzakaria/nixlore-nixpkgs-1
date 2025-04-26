From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmatrix: refactor and adopt
Date: Sat, 26 Apr 2025 12:06:11 +0000
Message-ID: <385212.c2832067443@nixpkgs.nixlore.dev>
In-Reply-To: <385212@nixpkgs.nixlore.dev>
References: <385212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385212#issuecomment-2832067443
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 385212`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14680909676

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-385212-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wsbiy28xbn7fnfj7fmlblwadcp4d5abg-cmatrix-2.0 \
  /nix/store/p73sjx6596w76vrrjjzl94m4w8868aix-hollywood-1.22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-385212-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b3n5av7ldl8a2575ldsyl816wgsqvqcr-cmatrix-2.0 \
  /nix/store/xyx4iv86pxff0yhyhi393bavc1hdbyz8-hollywood-1.22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-385212-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/194hs0gbbdcd7sqfvgjyjq81b9k7vwf5-cmatrix-2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cmatrix
- hollywood

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cmatrix
- hollywood

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cmatrix

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cmatrix
