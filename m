From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 0.11.4 -> 0.12.0
Date: Sun, 16 Feb 2025 15:06:28 +0000
Message-ID: <382580.c2661472515@nixpkgs.nixlore.dev>
In-Reply-To: <382580@nixpkgs.nixlore.dev>
References: <382580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382580#issuecomment-2661472515
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382580`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13356117195

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382580-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1qnc5cqnky18kijcng1n3s7fl0bw03sd-clorinde-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382580-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9lhm84qsazxs4ga5wi5335rr2dfa8367-clorinde-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382580-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h7b5p6fq5ha0qz70wglqn7ingj87mjqw-clorinde-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382580-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7zxfkapg8xy6faaqcvgrqdqbf1183xnj-clorinde-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- clorinde
