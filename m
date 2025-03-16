From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glance: 0.7.3 -> 0.7.6, fix version in footer
Date: Sun, 16 Mar 2025 16:48:54 +0000
Message-ID: <390430.c2727538310@nixpkgs.nixlore.dev>
In-Reply-To: <390430@nixpkgs.nixlore.dev>
References: <390430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390430#issuecomment-2727538310
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390430`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13885384249

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390430-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/grj2ixikdnlbs30k5li0kxqli7yqspiw-glance-0.7.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-390430-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/458kcxvmj5y8zq47k25dlgvlnls2rzla-glance-0.7.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390430-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ykn6yrspbc35kmsjhhzqh8nxd20dccyd-glance-0.7.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390430-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jnk9x396z4gl0nxkagw0rr8rlqk806sk-glance-0.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- glance
