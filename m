From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clorinde: 0.12.0 -> 0.12.1 and refactor
Date: Sun, 23 Feb 2025 00:15:25 +0000
Message-ID: <384372.c2676463060@nixpkgs.nixlore.dev>
In-Reply-To: <384372@nixpkgs.nixlore.dev>
References: <384372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384372#issuecomment-2676463060
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384372`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13477689132

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384372-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0hzp853p8vvfl3iw9ba7x9g83kbb7c4h-clorinde-0.12.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384372-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zn23n3r7csj8b40jx5sfsqqnvh8hkbgv-clorinde-0.12.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384372-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dld4w04s1jdbrwm49bvkhgw626hpqv9i-clorinde-0.12.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384372-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6rajh9sg0w2rlx8mslv6pkghkml7bwf8-clorinde-0.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- clorinde
