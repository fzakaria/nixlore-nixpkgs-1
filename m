From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.16.0-dev.2 -> 0.16.0-rc.1
Date: Thu, 15 May 2025 20:44:14 +0000
Message-ID: <407454.c2885012297@nixpkgs.nixlore.dev>
In-Reply-To: <407454@nixpkgs.nixlore.dev>
References: <407454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407454#issuecomment-2885012297
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407454`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15054411957

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407454-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rixy27qs47xj6am7qvkn3h2y3xd5znwg-uiua-0.16.0-rc.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407454-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bcg5jzgvqdnzk5dmz85x0p72rg1w891w-uiua-0.16.0-rc.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-407454-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gnd0vpgy9vp8cri1vkizfa41zhcdrzvr-uiua-0.16.0-rc.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable
