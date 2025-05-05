From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 1.18.7 -> 1.18.11
Date: Mon, 05 May 2025 22:55:50 +0000
Message-ID: <404213.c2852565654@nixpkgs.nixlore.dev>
In-Reply-To: <404213@nixpkgs.nixlore.dev>
References: <404213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404213#issuecomment-2852565654
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404213`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14847850589

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404213-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mgaafmcvzzb92s8570mbj65ya0rxslvz-mochi-1.18.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404213-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n97y6vpiikddl68rc93i4n4f6fdb3kq7-mochi-1.18.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404213-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/whss3h3rpijrxsa35wzq0jn58jia1hrd-mochi-1.18.11
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mochi

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mochi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mochi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mochi
