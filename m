From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryfetch: init at 0.1.9
Date: Wed, 19 Mar 2025 18:05:26 +0000
Message-ID: <387620.c2737578442@nixpkgs.nixlore.dev>
In-Reply-To: <387620@nixpkgs.nixlore.dev>
References: <387620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387620#issuecomment-2737578442
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 387620`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13953384622

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387620-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9zjw34snnfv4frfvd048rnpy1da1vkvw-countryfetch-0.1.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387620-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q1s0xfxpg1wlgmfqs62vv4j4fzprxgla-countryfetch-0.1.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387620-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iwwbppsrvbd907d0b2lyn7362naq9r5g-countryfetch-0.1.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387620-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fgin8x34im2ii6a2zskcbbyc2lcwpqba-countryfetch-0.1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- countryfetch

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- countryfetch
