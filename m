From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 3.7.13 -> 4.0.0
Date: Thu, 20 Feb 2025 16:49:06 +0000
Message-ID: <382884.c2672076255@nixpkgs.nixlore.dev>
In-Reply-To: <382884@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884#issuecomment-2672076255
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382884`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13439969913

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/db484vh52pgf3gj68iva53xwrp12sjj0-zipline-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9bgv8ljmr84cjkij3ns9cii519d8m4ha-zipline-4.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382884-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m1fjsmhwixp6hsviz5kpihpr8kk2y9ad-zipline-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ld6kjcds0x25b0cqd0h760yj9qf2wv9i-zipline-4.0.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zipline
