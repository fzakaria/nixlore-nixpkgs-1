From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ytdl-sub: enable tests
Date: Sun, 22 Jun 2025 15:16:23 +0000
Message-ID: <419014.c2994271262@nixpkgs.nixlore.dev>
In-Reply-To: <419014@nixpkgs.nixlore.dev>
References: <419014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419014#issuecomment-2994271262
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419014`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15807863221

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419014-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/44j42h93ix4qd7hkmv1ivz8mw18bzlpq-ytdl-sub-2025.06.19.post1 \
  /nix/store/l483gzvah8hcngda53n8rgi9015jx7f0-ytdl-sub-2025.06.19.post1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419014-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zb21m53lbzgnmxph4i8ln8l0bv1q55h9-ytdl-sub-2025.06.19.post1 \
  /nix/store/j0s49y667vdfc917ap2csxz0z8y66gx9-ytdl-sub-2025.06.19.post1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419014-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kgah14749h0ha2ms0lmp7dnx60wmbqnz-ytdl-sub-2025.06.19.post1 \
  /nix/store/32sryrhdpdd3vrgz4g5n7byw639nd7ac-ytdl-sub-2025.06.19.post1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
