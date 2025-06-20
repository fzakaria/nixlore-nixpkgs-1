From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.21.4 -> 0.21.5
Date: Fri, 20 Jun 2025 16:46:38 +0000
Message-ID: <418389.c2992238502@nixpkgs.nixlore.dev>
In-Reply-To: <418389@nixpkgs.nixlore.dev>
References: <418389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418389#issuecomment-2992238502
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418389`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15783493609

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418389-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w3p5r8vhafqrl7ijb4s5jf5gzrfqjny5-eza-0.21.5 \
  /nix/store/vsnvgwyzn8p2whrz90hx8vrha00234zw-eza-0.21.5-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418389-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c0qb68qgpqn8vw5x451hdjgph1zyg7rg-eza-0.21.5 \
  /nix/store/a5489q4myd7rnniszxdxx0kaghn3zzv2-eza-0.21.5-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418389-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3xmpp33yxsgwc33yb7205lk46sl39j0i-eza-0.21.5 \
  /nix/store/lmmnighydak5bnrxwbgm9q679r9qdp3x-eza-0.21.5-man
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- eza
- eza.man
