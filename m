From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.0.0 -> 4.0.1
Date: Thu, 13 Mar 2025 00:00:24 +0000
Message-ID: <389391.c2719382329@nixpkgs.nixlore.dev>
In-Reply-To: <389391@nixpkgs.nixlore.dev>
References: <389391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389391#issuecomment-2719382329
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389391`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13823675454

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389391-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/czjvr3kqn2xna28rzcp29cg3210rdvzq-zipline-4.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389391-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/byksafl2xhq5my4y6xk1z5jacqv7k79k-zipline-4.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389391-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k2fwg1q1kmzqr03yf32f90an6zbdj225-zipline-4.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389391-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r43gcrrsz41ra8r6jzpd6y6zhxa24yjd-zipline-4.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zipline
