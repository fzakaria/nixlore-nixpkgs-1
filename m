From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 0.15.1 -> 0.15.2
Date: Mon, 02 Jun 2025 23:10:58 +0000
Message-ID: <413401.c2932824356@nixpkgs.nixlore.dev>
In-Reply-To: <413401@nixpkgs.nixlore.dev>
References: <413401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413401#issuecomment-2932824356
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413401`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15404556292

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413401-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i9rp94n8zm548kchrmilslh1ih9xxx1c-clorinde-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-413401-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dlpczny8lglhfqjscl69750isq7dxrjp-clorinde-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-413401-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h930wjx6bmzmrk3jj18pas1231g5y0dg-clorinde-0.15.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde
