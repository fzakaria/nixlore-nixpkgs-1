From: "0xf61" <0xf61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.23.7 -> 1.23.8
Date: Tue, 13 May 2025 17:15:55 +0000
Message-ID: <406754.c2877344020@nixpkgs.nixlore.dev>
In-Reply-To: <406754@nixpkgs.nixlore.dev>
References: <406754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406754#issuecomment-2877344020
X-GitHub-Login: 0xf61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406754`

Logs: https://github.com/0xf61/nixpkgs-review-gha/actions/runs/15002319680

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406754-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cachixfornix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cachixfornix.cachix.org-1:CN3Rm7iBM+QgZkAy7U9vJ65NGthr7neAeQkRzqzWZZk=
  ' \
  /nix/store/f7akiwn4hs7xm13ks4srhm6icgk3l20j-gitea-1.23.8 \
  /nix/store/flxlz40v1474bqdr6almpz1hvgynkcyd-gitea-1.23.8-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-406754-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cachixfornix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cachixfornix.cachix.org-1:CN3Rm7iBM+QgZkAy7U9vJ65NGthr7neAeQkRzqzWZZk=
  ' \
  /nix/store/w083z4w67xhgq63b2y7nviffb6s3yfkg-gitea-1.23.8 \
  /nix/store/m0mmrar1vj5cfpjhs5wh4slbz8zag4ck-gitea-1.23.8-data
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406754-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cachixfornix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cachixfornix.cachix.org-1:CN3Rm7iBM+QgZkAy7U9vJ65NGthr7neAeQkRzqzWZZk=
  ' \
  /nix/store/lb5l8n904d8dhy0wj61ngmblxwy74ljx-gitea-1.23.8 \
  /nix/store/1cw62xfys3hrkxgps6d5fg2xdx9p0wmp-gitea-1.23.8-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-406754-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cachixfornix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cachixfornix.cachix.org-1:CN3Rm7iBM+QgZkAy7U9vJ65NGthr7neAeQkRzqzWZZk=
  ' \
  /nix/store/fdvw8cd2hjvi17ax3y8qchwl8bwd9cb3-gitea-1.23.8 \
  /nix/store/hssxlm2pnjlyhlv6yynbcxp46148kppp-gitea-1.23.8-data
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- gitea
- gitea.data

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- gitea
- gitea.data

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gitea
- gitea.data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gitea
- gitea.data
