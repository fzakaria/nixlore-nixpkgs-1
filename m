From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua{,-unstable}: 0.16.0 -> 0.16.2
Date: Thu, 22 May 2025 12:41:47 +0000
Message-ID: <409752.c2901087865@nixpkgs.nixlore.dev>
In-Reply-To: <409752@nixpkgs.nixlore.dev>
References: <409752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409752#issuecomment-2901087865
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409752`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15186466829

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409752-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pwx6j0r2vfzyvbi3xwvsqf9hy1y665xx-uiua-0.16.2 \
  /nix/store/psk804y2sampd1q32zx117gr3jxmczhh-uiua386-0.16.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409752-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/473l28r25nr3i0sjnaahbdcfdsg0qynr-uiua-0.16.2 \
  /nix/store/zq4r445wgvmykx976l7ssxalwk274ix6-uiua386-0.16.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409752-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gsnnlqvw53vv31g4wj5hqydm3w7p09mn-uiua-0.16.2 \
  /nix/store/nkf84j7vr9ln0k77w6gskakg84ck2zjr-uiua386-0.16.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- uiua (uiua-unstable)
- uiua386

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- uiua (uiua-unstable)
- uiua386

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- uiua (uiua-unstable)
- uiua386

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- uiua (uiua-unstable)
- uiua386
