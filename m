From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqfmt: init at 0-unstable-2024-08-15
Date: Sat, 22 Mar 2025 13:15:02 +0000
Message-ID: <391798.c2745262941@nixpkgs.nixlore.dev>
In-Reply-To: <391798@nixpkgs.nixlore.dev>
References: <391798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391798#issuecomment-2745262941
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391798`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14008889866

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-391798-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r19big36ybc6yjdlxy9scsm6krif400i-jqfmt-0-unstable-2024-08-15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-391798-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g3awkcf615wx6nqwam4zq9n1mp8fqgas-jqfmt-0-unstable-2024-08-15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-391798-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5bs87zlxsw50ig3w27xvpigvmhq4c3hq-jqfmt-0-unstable-2024-08-15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-391798-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5lfgmk29sj1x8m5d3fd30mnhazyi0cfg-jqfmt-0-unstable-2024-08-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jqfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jqfmt

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- jqfmt

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- jqfmt
