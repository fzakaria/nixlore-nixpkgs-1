From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: init at 0.1.1
Date: Sun, 11 May 2025 18:47:53 +0000
Message-ID: <405966.c2870047456@nixpkgs.nixlore.dev>
In-Reply-To: <405966@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966#issuecomment-2870047456
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405966`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14958670395

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405966-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v2fq34cri5khph6adqqpx4vxnbvn7m6h-gitsnip-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405966-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/720f9hdcbrg5y9zfb3z8sh4xiddvjkix-gitsnip-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405966-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q5qlcmshc6lqaw0gpm3axrmrvcy7zlhd-gitsnip-0.1.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gitsnip

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- gitsnip

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitsnip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitsnip
