From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: remove XDG_RUNTIME_DIR in check phase
Date: Mon, 24 Feb 2025 15:10:21 +0000
Message-ID: <384634.c2678751673@nixpkgs.nixlore.dev>
In-Reply-To: <384634@nixpkgs.nixlore.dev>
References: <384634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384634#issuecomment-2678751673
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384634`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13500824093

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384634-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/03jpyvc7mnzmm3a6bipfcl2vwccs3d6h-niri-25.02 \
  /nix/store/jhrbn5v413nr8b9lbg0r729fjl8j8skw-stardust-xr-kiara-0-unstable-2024-07-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384634-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m3fwi4l2b6phyd6cn58ifr3v1ziiv95h-niri-25.02 \
  /nix/store/j7jr7g00kgmhpvaww29jxj510917i8m1-stardust-xr-kiara-0-unstable-2024-07-13
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- niri
- stardust-xr-kiara

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- niri
- stardust-xr-kiara
