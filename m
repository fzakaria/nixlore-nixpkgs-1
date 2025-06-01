From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] proksi: 0.5.3-unstable-2025-05-19 -> 0.6.0
Date: Sun, 01 Jun 2025 02:19:27 +0000
Message-ID: <412805.c2926296696@nixpkgs.nixlore.dev>
In-Reply-To: <412805@nixpkgs.nixlore.dev>
References: <412805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412805#issuecomment-2926296696
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412805`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15369776034

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412805-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fn02xibpm0x3slxsq0clcbp8mg1hkzcw-proksi-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412805-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wkg4anasxc3kj712xjhbbnkgjva16m4l-proksi-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412805-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pix5dwcmfljcp7g0s14h9i702in9c2y0-proksi-0.6.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi
