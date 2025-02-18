From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpls: init at 0.12.0
Date: Tue, 18 Feb 2025 14:31:41 +0000
Message-ID: <381544.c2665886802@nixpkgs.nixlore.dev>
In-Reply-To: <381544@nixpkgs.nixlore.dev>
References: <381544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381544#issuecomment-2665886802
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 381544`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13392684116

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381544-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nyfcbxgkgns5f0i7dr229m04w8hhnyvg-mpls-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-381544-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fcckifgb0y5nqgxvlwzvy5fhyxs4b89f-mpls-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381544-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zgxjc9ifpzcqmysdk2wyw8igg8qgxywa-mpls-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-381544-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mngcmy9s75zjmj0kkxpc3m9sgazf1jx4-mpls-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mpls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mpls

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- mpls

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- mpls
