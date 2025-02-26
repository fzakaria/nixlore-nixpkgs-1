From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailspin: fix build and refactor
Date: Wed, 26 Feb 2025 18:00:23 +0000
Message-ID: <385327.c2685804948@nixpkgs.nixlore.dev>
In-Reply-To: <385327@nixpkgs.nixlore.dev>
References: <385327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385327#issuecomment-2685804948
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 385327`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13550138306

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-385327-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ikhgfwnp1p62gqmg4zcn82as8cvf0lzw-tailspin-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-385327-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nmbd554vadwdvma7dj74627ad4jqpp5n-tailspin-4.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-385327-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/llsn3q85l5j3yb7hmqm7g49bid4gzgd0-tailspin-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-385327-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v5jwxq8q929pgaiapqvh8h6dswcfckkw-tailspin-4.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tailspin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tailspin

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- tailspin

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tailspin
