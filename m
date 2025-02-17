From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] koto: init at 0.15.2
Date: Mon, 17 Feb 2025 23:56:42 +0000
Message-ID: <382973.c2664248617@nixpkgs.nixlore.dev>
In-Reply-To: <382973@nixpkgs.nixlore.dev>
References: <382973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382973#issuecomment-2664248617
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382973`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13380227202

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382973-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rbvxkgks3ry1c38plbp4666mdkpsmnib-koto-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382973-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j04aj9fff4c2pjj370r568fpyqcr35sx-koto-0.15.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382973-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3f6q54l5w882hg90cr3cxsy45y2k57s4-koto-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382973-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i31pikadkdi0yzjk1zkkfjr90fh54a4h-koto-0.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koto

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- koto

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- koto
