From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] attic-client: 0-unstable-2025-07-01 -> 0-unstable-2025-07-08, use nix 2.28, fix updateScript
Date: Tue, 08 Jul 2025 14:27:52 +0000
Message-ID: <423483.c3049193431@nixpkgs.nixlore.dev>
In-Reply-To: <423483@nixpkgs.nixlore.dev>
References: <423483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423483#issuecomment-3049193431
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423483`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16145495162

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423483-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g8sd45cwixpbs81xyb0vmavi80q89shn-attic-0-unstable-2025-07-06 \
  /nix/store/2qsw2pxr4d22m6vas0l7i02q1a602xv7-attic-0-unstable-2025-07-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423483-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p47i8lgncfgsx6r14jq6xagkkv90z3xd-attic-0-unstable-2025-07-06 \
  /nix/store/0bms4cav067gnqhr3yp8by73xya0rxmd-attic-0-unstable-2025-07-06
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423483-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pm1i5n2fd19xamw3aj2qxd8kc3kcfyla-attic-0-unstable-2025-07-06 \
  /nix/store/3s053j7snx4gr0i5s1kjajlikwj7kx5h-attic-0-unstable-2025-07-06
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- attic-client
- attic-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- attic-client
- attic-server

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- attic-client
- attic-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- attic-client
- attic-server
