From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 0.14.0 -> 0.14.2
Date: Fri, 28 Mar 2025 08:32:23 +0000
Message-ID: <393788.c2760549300@nixpkgs.nixlore.dev>
In-Reply-To: <393788@nixpkgs.nixlore.dev>
References: <393788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393788#issuecomment-2760549300
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393788`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14124826761

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393788-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ih3n2v0vi0qrdg498jnh9zgwhmz0qw2m-clorinde-0.14.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393788-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/42i4612ps9gi194wgy96n6nqmzw2fgwf-clorinde-0.14.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393788-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sgvcj3qz91igvb9cp7k3wdbvvphqwqd1-clorinde-0.14.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393788-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vwylbi17gcr8xby8lcz66psh7cbbs26n-clorinde-0.14.2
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
