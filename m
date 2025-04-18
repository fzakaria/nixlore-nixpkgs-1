From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koto-ls: 0.15.0 -> 0.15.3, refactor
Date: Fri, 18 Apr 2025 13:53:28 +0000
Message-ID: <399750.c2815491701@nixpkgs.nixlore.dev>
In-Reply-To: <399750@nixpkgs.nixlore.dev>
References: <399750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399750#issuecomment-2815491701
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 399750`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14536064879

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399750-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c4jzzlzbiq1pp2k8jgvz1ab8kr28ysiv-koto-ls-0.15.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-399750-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9a4cgwmvfh0dlph51a58r32wxhj228c7-koto-ls-0.15.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-399750-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z66a3xlbawcvf1ar9pivv5v5bbd562lz-koto-ls-0.15.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-399750-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h0f0lbvrwdcwsx2bny04q962f8sylni4-koto-ls-0.15.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- koto-ls
