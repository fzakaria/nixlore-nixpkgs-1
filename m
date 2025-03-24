From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryfetch: set OPENSSL_NO_VENDOR env var
Date: Mon, 24 Mar 2025 15:53:49 +0000
Message-ID: <392746.c2748613294@nixpkgs.nixlore.dev>
In-Reply-To: <392746@nixpkgs.nixlore.dev>
References: <392746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392746#issuecomment-2748613294
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 392746`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14039560258

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-392746-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9hhai9yka9psmc0rddgc489jmnlvrxr3-countryfetch-0.1.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-392746-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zszx6lam66c8s3f7g4v81lqin74nksjs-countryfetch-0.1.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-392746-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2qgrdhzzp0hznyfa9zpqvqcss2vm8cpz-countryfetch-0.1.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-392746-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/336pga1x85vchgky0f30b6820s611nhb-countryfetch-0.1.9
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
