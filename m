From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niri: 25.01 -> 25.02 and refactor
Date: Sat, 22 Feb 2025 09:47:48 +0000
Message-ID: <384183.c2676124817@nixpkgs.nixlore.dev>
In-Reply-To: <384183@nixpkgs.nixlore.dev>
References: <384183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384183#issuecomment-2676124817
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384183`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13471645884

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m2i7agy3c8h6r1c005kr9jvr5w0g2chm-niri-25.02 \
  /nix/store/h84nzz92cwlbxkgfi17i7l9lw424d4xl-stardust-xr-kiara-0-unstable-2024-07-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zhg64qasq9fb229nj6kk8mjpfdv56qxm-niri-25.02 \
  /nix/store/nhb5j46zp1crwjxiq0fdfxf47a14fpj4-stardust-xr-kiara-0-unstable-2024-07-13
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
