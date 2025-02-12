From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] difftastic: 0.62.0 -> 0.63.0 and modernize
Date: Wed, 12 Feb 2025 00:45:36 +0000
Message-ID: <381237.c2652379639@nixpkgs.nixlore.dev>
In-Reply-To: <381237@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237#issuecomment-2652379639
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 381237`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13274862718

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381237-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i2abls48bk4lv07b89p781njwjz7h0mr-difftastic-0.63.0 \
  /nix/store/w2pqmjj907vj51cgsm2ly7vkhkg5b0hg-nix-unit-2.24.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381237-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/miglyr69yi2k46pwa6q40ildjn5vmicm-difftastic-0.63.0 \
  /nix/store/7bf4zj1nlv7dsz3llcmpia3nqvp7vl7j-nix-unit-2.24.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381237-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2drzp303hjzi1nw9v5zcmvjiyfabcc8x-difftastic-0.63.0 \
  /nix/store/a55zjkzj1x9rrg53g2046h7ygyv6qmjn-nix-unit-2.24.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381237-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9f2ff7hcvzq43n2dp0mqvmb6b30yc8iw-difftastic-0.63.0 \
  /nix/store/wjhbbs9yamxai6bi2ymybqmjksp5zad2-nix-unit-2.24.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit
