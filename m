From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: init at 0.0.29
Date: Sat, 15 Mar 2025 00:13:05 +0000
Message-ID: <375965.c2726041679@nixpkgs.nixlore.dev>
In-Reply-To: <375965@nixpkgs.nixlore.dev>
References: <375965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375965#issuecomment-2726041679
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 375965`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13867349164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-375965-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p5mxv4405bgxbq4jpd29aa6ngiv28042-filen-cli-0.0.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-375965-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8idpm01mrz1m74fg7f8c0llij0x5v2ci-filen-cli-0.0.29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-375965-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yidrp9fn0jgrnrr8ckb0c6a0d5w6b4sn-filen-cli-0.0.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-375965-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mcyyq8kmb518q8vchhylwp4pclbdmckm-filen-cli-0.0.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filen-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filen-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- filen-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- filen-cli
