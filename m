From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] gitlab: 17.11.2 -> 17.11.3
Date: Thu, 22 May 2025 01:48:04 +0000
Message-ID: <409541.c2899671477@nixpkgs.nixlore.dev>
In-Reply-To: <409541@nixpkgs.nixlore.dev>
References: <409541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409541#issuecomment-2899671477
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409541`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15176148587

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409541-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6svj077pbll0arndfhn3kmlv4psg6q9g-gitaly-17.11.3 \
  /nix/store/n6xa461bz6qdzb6iv1agnji0m2f6xxnw-gitlab-container-registry-4.22.0 \
  /nix/store/c8s18zlmhicy11inm0ychhmins6p98bm-gitlab-ee-17.11.3 \
  /nix/store/ald2zq0m0pjilgsx49cnwwb6kvzyvf54-gitlab-pages-17.11.3 \
  /nix/store/12llw83b3hik7mcns3h6xa6wkfm6g8zp-gitlab-shell-14.42.0 \
  /nix/store/fppyxf683q3arzlgv036ndkrq7p1mgwy-gitlab-workhorse-17.11.3 \
  /nix/store/6r66w61n6nqvlcva4bkna5kfsnl4vmdr-gitlab-17.11.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409541-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rxhs2k8ds5wl3r0v90lvdxd3bwl3cla6-gitaly-17.11.3 \
  /nix/store/cfhdc25qfwj4aqlf7ldrlkg6322vd0x4-gitlab-pages-17.11.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409541-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6cimwrs6g47xs1djarxv3vx13z3rk0c4-gitlab-pages-17.11.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- gitaly
- gitlab
- gitlab-container-registry
- gitlab-ee
- gitlab-pages
- gitlab-shell
- gitlab-workhorse

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-container-registry

  :white_check_mark: 2 packages built:

- gitaly
- gitlab-pages

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-container-registry

  :white_check_mark: 1 package built:

- gitlab-pages
