From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laze: init at 0.1.35
Date: Wed, 14 May 2025 20:48:57 +0000
Message-ID: <407088.c2881539919@nixpkgs.nixlore.dev>
In-Reply-To: <407088@nixpkgs.nixlore.dev>
References: <407088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407088#issuecomment-2881539919
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407088`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15030552036

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407088-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hq3i0q09mrldzsxxx2vvh9pqzy1dzyyf-laze-0.1.35
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407088-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nzgvzbz18y9x2z4j25fp8ssywzsi1qk5-laze-0.1.35
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-407088-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g1wby5bvar2kfjiwnspn1r7fs4b3qzpq-laze-0.1.35
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- laze

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- laze

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- laze

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- laze
