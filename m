From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 15:55:57 +0000
Message-ID: <423741.c3053177778@nixpkgs.nixlore.dev>
In-Reply-To: <423741@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#issuecomment-3053177778
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423741`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16174047399

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423741-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g53ivy1g1wb49b6jysdmnnhcjks4v0bk-somo-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423741-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v2q069fwqzxfmgfpbbb86yg4vmh11yzv-somo-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423741-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ji31ycr1hqdwp993hsrrbrfzmqyqnf1g-somo-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- somo
