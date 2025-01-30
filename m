From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.20.18 -> 0.20.19
Date: Thu, 30 Jan 2025 10:44:34 +0000
Message-ID: <377918.c2624133679@nixpkgs.nixlore.dev>
In-Reply-To: <377918@nixpkgs.nixlore.dev>
References: <377918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377918#issuecomment-2624133679
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377918`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13050358534

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377918-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6rcximbclwl6dqdqx9vm9j9lspc1hf4k-eza-0.20.19 \
  /nix/store/as0alkgir72hcgsh04g632y2yvpvdp2x-eza-0.20.19-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377918-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k7yfnq3aarzh0vhq9dhiq7lhbfdqjczq-eza-0.20.19 \
  /nix/store/aw3sdlmx2yjx1cq4bgk1cpymzgq97ncl-eza-0.20.19-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377918-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vq6p85l247wl3c6g6hf3sm6lh323f5p3-eza-0.20.19 \
  /nix/store/yh17rsx9ny2nwdfhc4x37s8zrpmz3ybz-eza-0.20.19-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377918-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9liqjd3dxkyhqlaq5bqx890qaywicvqm-eza-0.20.19 \
  /nix/store/av699g7wah4qzi2xiair8xm44pjjh32p-eza-0.20.19-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- eza
- eza.man
