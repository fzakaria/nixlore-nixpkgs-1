From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: 0.21.4 -> 0.21.6
Date: Sun, 11 May 2025 09:01:43 +0000
Message-ID: <404415.c2869641603@nixpkgs.nixlore.dev>
In-Reply-To: <404415@nixpkgs.nixlore.dev>
References: <404415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404415#issuecomment-2869641603
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404415`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14954035313

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404415-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zmc5jgvx4rmbr96dh8misp6iih0y46zm-affine-0.21.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404415-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gwcmjgry7lvwsw07kpf5q7p6ync0wbwa-affine-0.21.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404415-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kjlgic9i4hiaq85az8c4n6fhz30xdc7n-affine-0.21.6
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- affine

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- affine

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- affine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- affine
