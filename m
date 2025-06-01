From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] ncdu_1: 1.18.1 -> 1.22
Date: Sun, 01 Jun 2025 01:07:46 +0000
Message-ID: <412790.c2926224408@nixpkgs.nixlore.dev>
In-Reply-To: <412790@nixpkgs.nixlore.dev>
References: <412790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412790#issuecomment-2926224408
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412790`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15369308195

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412790-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1jq4c30aqmhhmkw37kmclchn8rnw6mri-ncdu-1.22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412790-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nq7i2g3b3qfl804zqz83ph78ms283cv7-ncdu-1.22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412790-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fq85z2cf93klmcy43xppm1pg4qq6d9x9-ncdu-1.22
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu_1

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu_1

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu_1

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu_1
