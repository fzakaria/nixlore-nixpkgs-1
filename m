From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: 0.5.3-unstable-2025-05-19 -> 0.6.0
Date: Fri, 30 May 2025 19:02:06 +0000
Message-ID: <412437.c2923242005@nixpkgs.nixlore.dev>
In-Reply-To: <412437@nixpkgs.nixlore.dev>
References: <412437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412437#issuecomment-2923242005
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412437`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15353284426

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412437-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fn02xibpm0x3slxsq0clcbp8mg1hkzcw-proksi-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412437-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wkg4anasxc3kj712xjhbbnkgjva16m4l-proksi-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412437-aarch64-darwin \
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
