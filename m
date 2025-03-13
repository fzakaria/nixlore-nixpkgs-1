From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: init at 0.7.0
Date: Thu, 13 Mar 2025 08:11:37 +0000
Message-ID: <389352.c2720321494@nixpkgs.nixlore.dev>
In-Reply-To: <389352@nixpkgs.nixlore.dev>
References: <389352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389352#issuecomment-2720321494
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389352`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13829804107

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389352-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rz7dkcgfn0z32d8bgfp3kxpsnqhgwjsp-uutils-findutils-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389352-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/20bnfjxpsxz7jybx6rmvjaifrsy41a9w-uutils-findutils-0.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389352-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/phdmwy0gp6fl9xhcjzv9ky9aqlr74gxq-uutils-findutils-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-389352-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8pm4b27b5m0xypiy3bcq6k2bkxm2znr2-uutils-findutils-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-findutils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-findutils

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- uutils-findutils

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- uutils-findutils
