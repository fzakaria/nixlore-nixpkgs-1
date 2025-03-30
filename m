From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-crx3: 1.5.1 -> 1.6.0, add versionCheckHook
Date: Sun, 30 Mar 2025 18:03:01 +0000
Message-ID: <394684.c2764677622@nixpkgs.nixlore.dev>
In-Reply-To: <394684@nixpkgs.nixlore.dev>
References: <394684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394684#issuecomment-2764677622
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 394684`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14158529118

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394684-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c81kksrxbbrzd03kw4xjhdxcz2cvgg5j-go-crx3-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-394684-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1py0349q27hsr6dvi0sr3vvswgm8v4p0-go-crx3-1.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394684-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3fb6dg6fq0ljii4c0y6s3ck401dj2bl2-go-crx3-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-394684-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bydmckpbm74hbggn1sjbwqijw4nmi8l2-go-crx3-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-crx3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-crx3

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- go-crx3

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- go-crx3
