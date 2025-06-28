From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.6 -> 1.7.8
Date: Sat, 28 Jun 2025 20:55:47 +0000
Message-ID: <420847.c3016027120@nixpkgs.nixlore.dev>
In-Reply-To: <420847@nixpkgs.nixlore.dev>
References: <420847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420847#issuecomment-3016027120
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420847`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15948038635

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420847-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dmq7zzc4llj0ddxg1ycs8dzxzimixr7l-privatebin-1.7.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420847-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fgr27clp6mfaxx0rxmam2rm5narx0mv-privatebin-1.7.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420847-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jszv5wpgh5mzq6h7nd65yrpi30zryg8m-privatebin-1.7.7
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin
