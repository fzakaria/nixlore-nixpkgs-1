From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactionmenu: init at 3.1.7
Date: Wed, 23 Apr 2025 18:37:24 +0000
Message-ID: <397413.c2825180202@nixpkgs.nixlore.dev>
In-Reply-To: <397413@nixpkgs.nixlore.dev>
References: <397413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397413#issuecomment-2825180202
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397413`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14625449507

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397413-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/brq45i6spai8mkfxxj3csj7q67dbih5c-python3.12-reactionmenu-3.1.7 \
  /nix/store/7qcpyy1h47yb52pfyvdcjzqj2p8dlrcg-python3.12-reactionmenu-3.1.7-dist \
  /nix/store/kj6i1fqa9farmy9rjqvfp4k6jqsjl72r-python3.13-reactionmenu-3.1.7 \
  /nix/store/nkyy7pmlkq2m7inn632xinzbb3rlhf1k-python3.13-reactionmenu-3.1.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397413-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qqzznpn34nr6w10j3v7nflw1knv7zd6b-python3.12-reactionmenu-3.1.7 \
  /nix/store/asn6d0axkz1y1xzyqilfcalz6wpafg8y-python3.12-reactionmenu-3.1.7-dist \
  /nix/store/0y4m39lvnhlmdxh3s5hwbr06kn5xyy88-python3.13-reactionmenu-3.1.7 \
  /nix/store/iq66bim2rqckdw46ng0s4shxrvcijs01-python3.13-reactionmenu-3.1.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397413-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/alsda20japb6f4pn61vca07mhawqfm52-python3.12-reactionmenu-3.1.7 \
  /nix/store/23pzhdw6md3qzfb613hjp08n0904wsrc-python3.12-reactionmenu-3.1.7-dist \
  /nix/store/7vqkqq2xacb192zzz95pnzzfcx9hly1m-python3.13-reactionmenu-3.1.7 \
  /nix/store/lsmpqjih8h3y7pbl9qllqr554g9ibli0-python3.13-reactionmenu-3.1.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.reactionmenu
- python312Packages.reactionmenu.dist
- python313Packages.reactionmenu
- python313Packages.reactionmenu.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.reactionmenu
- python312Packages.reactionmenu.dist
- python313Packages.reactionmenu
- python313Packages.reactionmenu.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.reactionmenu
- python312Packages.reactionmenu.dist
- python313Packages.reactionmenu
- python313Packages.reactionmenu.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.reactionmenu
- python312Packages.reactionmenu.dist
- python313Packages.reactionmenu
- python313Packages.reactionmenu.dist
