From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: init at 0-unstable-2025-06-23
Date: Tue, 24 Jun 2025 12:47:13 +0000
Message-ID: <418817.c3000326291@nixpkgs.nixlore.dev>
In-Reply-To: <418817@nixpkgs.nixlore.dev>
References: <418817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418817#issuecomment-3000326291
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418817`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15850698063

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f9hv3nyx1mn34whp5lb349gkc7ndw70g-bruijn-0-unstable-2025-06-23 \
  /nix/store/8a8is5dkx14hhkjv6d1mgiz4xfqbhqcy-bruijn-0-unstable-2025-06-23-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418817-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pcfxbsr256mya7z3k6ajkix5rp82wnj2-bruijn-0-unstable-2025-06-23 \
  /nix/store/4011zpwnjjc63f1j4srv8s4c17177zyn-bruijn-0-unstable-2025-06-23-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418817-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d0hqmk6c1q12g64sw4x1c1ra8nb0pq57-bruijn-0-unstable-2025-06-23 \
  /nix/store/xr7lqwhyfhzpvrshfpf51k3689m9h9zn-bruijn-0-unstable-2025-06-23-data
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data
