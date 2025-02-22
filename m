From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.15.0-dev.1 -> 0.15.0-dev.2
Date: Sat, 22 Feb 2025 19:47:49 +0000
Message-ID: <384317.c2676368978@nixpkgs.nixlore.dev>
In-Reply-To: <384317@nixpkgs.nixlore.dev>
References: <384317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384317#issuecomment-2676368978
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384317`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13475891549

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384317-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vpwrkdjfq2bibcqvy829055vc9yamdzn-uiua-0.15.0-dev.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384317-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c4vj8hhz0hvidbis8l2yrricjlyxz1n8-uiua-0.15.0-dev.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384317-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c25mcw6zs4lrpv7fd0gdy8z7f2l0763l-uiua-0.15.0-dev.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384317-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dnrhss5dfqggz9gd2kzmirfsm5ldx3xx-uiua-0.15.0-dev.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable
