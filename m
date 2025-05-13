From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maa-assistant-arknights: 5.15.1 -> 5.16.4
Date: Tue, 13 May 2025 15:08:57 +0000
Message-ID: <406625.c2876915840@nixpkgs.nixlore.dev>
In-Reply-To: <406625@nixpkgs.nixlore.dev>
References: <406625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406625#issuecomment-2876915840
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406625`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14999730884

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406625-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gkzh6jxj1a27jmf2x3lzba4k2vz1nya8-maa-assistant-arknights-5.16.4 \
  /nix/store/l7wpzpc5d1pffar57wj6zwsm3f34ip6k-maa-cli-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406625-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r3i2x68scrhmsdn8xa34pvj6328swdnh-maa-assistant-arknights-5.16.4 \
  /nix/store/5jnnxp26mb7a8il0lc6cd82b7n4ahca6-maa-cli-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406625-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rlkqja83g6y709m04hrzdj3p1k977dz6-maa-assistant-arknights-5.16.4 \
  /nix/store/xzc1nz19df25mlgvk84qqkzryhpd4y0j-maa-cli-0.5.5
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- maa-assistant-arknights
- maa-cli

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- maa-assistant-arknights
- maa-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- maa-assistant-arknights
- maa-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- maa-assistant-arknights
- maa-cli
