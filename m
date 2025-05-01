From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.6.1 -> 3.8.6
Date: Thu, 01 May 2025 21:30:51 +0000
Message-ID: <403308.c2845825595@nixpkgs.nixlore.dev>
In-Reply-To: <403308@nixpkgs.nixlore.dev>
References: <403308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403308#issuecomment-2845825595
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403308`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14783831660

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403308-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p83zka56k4jg7vkq8l3r0drdch9sd255-smtp4dev-3.8.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403308-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q96bmgs3fk79vm4h44yif4g60yn18ygx-smtp4dev-3.8.6
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- smtp4dev

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- smtp4dev
