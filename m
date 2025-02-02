From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trdsql: init at 1.1.0
Date: Sun, 02 Feb 2025 13:43:47 +0000
Message-ID: <378213.c2629402515@nixpkgs.nixlore.dev>
In-Reply-To: <378213@nixpkgs.nixlore.dev>
References: <378213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378213#issuecomment-2629402515
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378213`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13099317112

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378213-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rkzbmx02fvqz22qf7z3nh07l4pk1gmfd-trdsql-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378213-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6bcq7l0xrvzfc2p0hh9cinrmch56gya6-trdsql-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378213-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p8p1q7yc7zc1sgbrvnp1wx5pvv2qg2b5-trdsql-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378213-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/565qfn9gniqw7hhkk2b828ia1ajlqrbc-trdsql-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- trdsql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- trdsql

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- trdsql

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- trdsql
