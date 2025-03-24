From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.15.0-dev.2 -> 0.15.0-rc.1
Date: Mon, 24 Mar 2025 18:00:40 +0000
Message-ID: <392791.c2748987730@nixpkgs.nixlore.dev>
In-Reply-To: <392791@nixpkgs.nixlore.dev>
References: <392791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392791#issuecomment-2748987730
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 392791`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14042057393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-392791-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6kq7v5j707j51v3x3lm70cbl80b9jbrz-uiua-0.15.0-rc.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-392791-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gq3n7x9b55fzdrkikzb20s9qrcxyciv3-uiua-0.15.0-rc.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-392791-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gsgx5bf23njyg6mi19p1rxa8m1gbh3w2-uiua-0.15.0-rc.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-392791-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x46c4iaxg0s55q22f566cqqw1xh9sy0r-uiua-0.15.0-rc.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- uiua-unstable
