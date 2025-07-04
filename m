From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: 0-unstable-2025-05-29 -> 0-unstable-2025-07-01
Date: Fri, 04 Jul 2025 23:51:51 +0000
Message-ID: <422518.c3037437746@nixpkgs.nixlore.dev>
In-Reply-To: <422518@nixpkgs.nixlore.dev>
References: <422518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422518#issuecomment-3037437746
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422518`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16082214330

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-422518-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dhbys0w3f2f7z5818z8jsm0bk8vpb89v-attic-0-unstable-2025-07-01 \
  /nix/store/dkkx890v6c0fiips0d3xf9l5ss8ab7nc-attic-0-unstable-2025-07-01
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-422518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q9jjdj8x8jjj6w8k5d7g1hdg3yn1dbmy-attic-0-unstable-2025-07-01 \
  /nix/store/xim83ncsil2534hf4v25ysm8g9lncgvx-attic-0-unstable-2025-07-01
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-422518-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/681wqd9i6vyv3bpybdl7w16hknizvqnz-attic-0-unstable-2025-07-01 \
  /nix/store/cnms70319s5hbqggjgb4106pcb6ppb8z-attic-0-unstable-2025-07-01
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
