From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 3.7.13 -> 4.0.0
Date: Mon, 17 Feb 2025 18:43:10 +0000
Message-ID: <382884.c2663874116@nixpkgs.nixlore.dev>
In-Reply-To: <382884@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884#issuecomment-2663874116
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382884`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13376344226

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/45wii8lhrbmv4v6zbrdcm9v4dzvlqv9d-zipline-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ymigg8p78dyphdg9v9a27v7a3va6vj3p-zipline-4.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382884-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i0qyfr3w6vjs6jd9dk95l9vn794hy7dl-zipline-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ly5mqqdi3j9y6wrhfk0014h4ndjdkm7y-zipline-4.0.0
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
