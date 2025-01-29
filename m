From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: init at 0.0.29
Date: Wed, 29 Jan 2025 20:08:48 +0000
Message-ID: <375965.c2622735205@nixpkgs.nixlore.dev>
In-Reply-To: <375965@nixpkgs.nixlore.dev>
References: <375965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375965#issuecomment-2622735205
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 375965`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13039417275

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-375965-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4a1glbcnwchfpssxl1r1hv2mkxn71fcb-filen-cli-0.0.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-375965-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4fk1pgs6gs8400ck7nc1zhn5l90l0pzy-filen-cli-0.0.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filen-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filen-cli

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- filen-cli

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- filen-cli
