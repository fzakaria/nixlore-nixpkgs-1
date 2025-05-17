From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 25.02 -> 25.05
Date: Sat, 17 May 2025 14:14:03 +0000
Message-ID: <407974.c2888420051@nixpkgs.nixlore.dev>
In-Reply-To: <407974@nixpkgs.nixlore.dev>
References: <407974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407974#issuecomment-2888420051
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 407974`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15085856595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407974-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i0dsz2fpih999njs3gf520hi2vbbvjmw-niri-25.05 \
  /nix/store/3nij59dfkn7pfk604gri6xh7yacycg00-stardust-xr-kiara-0-unstable-2024-07-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-407974-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9938nyx8kmxxiyrjyix0hrjq0ks1vbw1-niri-25.05 \
  /nix/store/7fn9vprihl6m3l17mn4n9mylsfkizmvs-stardust-xr-kiara-0-unstable-2024-07-13
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- niri
- stardust-xr-kiara

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- niri
- stardust-xr-kiara
