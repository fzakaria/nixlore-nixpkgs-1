From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: 0.7.0 -> 0.8.0
Date: Sun, 06 Apr 2025 21:48:12 +0000
Message-ID: <396650.c2781688670@nixpkgs.nixlore.dev>
In-Reply-To: <396650@nixpkgs.nixlore.dev>
References: <396650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396650#issuecomment-2781688670
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 396650`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14296637114

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396650-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gj3x19qam27z797qasnx4jjywbv3qmfv-gclient2nix \
  /nix/store/yrz9z4dlczlvkqixpq2ad5azaxw8pcxq-uutils-findutils-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-396650-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5grl18p3j2vvqpg8hb5gs052jdhqsg6y-gclient2nix \
  /nix/store/72fmv8qscr4644kxdnm48dp0dqm20pbd-uutils-findutils-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-396650-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kh5n88jiiy3f8dd58r7wq1xbydg4l1f7-gclient2nix \
  /nix/store/cx57l5apqwk0xws0lhxg06qy9qqp76mi-uutils-findutils-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-396650-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/awsfmdwi4c4lbr24nkkmb6hvxhk0zd6p-gclient2nix \
  /nix/store/m83673gpsjzw6ag27nbcidmv7pzdkqfh-uutils-findutils-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gclient2nix
- uutils-findutils

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gclient2nix
- uutils-findutils

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- gclient2nix
- uutils-findutils

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- gclient2nix
- uutils-findutils
