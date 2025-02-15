From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koto: init at 0.15.2
Date: Sat, 15 Feb 2025 15:30:24 +0000
Message-ID: <382328.c2660972248@nixpkgs.nixlore.dev>
In-Reply-To: <382328@nixpkgs.nixlore.dev>
References: <382328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382328#issuecomment-2660972248
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382328`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13346121784

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382328-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/halmwdvsyhfks617agrdnvj03ydk0cf8-koto-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382328-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lyqj9vx6mkxhqvcg3a0my1jrxdzqg0cl-koto-0.15.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382328-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vw50zllknchbhbhlpc4d8absyrsjmw0a-koto-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382328-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l4q3i9pd5l5nr03aghg5kcl0kfsbvgc2-koto-0.15.2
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
