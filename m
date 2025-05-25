From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] niri: 25.05 -> 25.05.1
Date: Sun, 25 May 2025 12:19:30 +0000
Message-ID: <410775.c2907793559@nixpkgs.nixlore.dev>
In-Reply-To: <410775@nixpkgs.nixlore.dev>
References: <410775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410775#issuecomment-2907793559
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410775`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15237603827

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410775-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vgj01ziv9z1ybxms085wk57qhcc2glj9-niri-25.05.1 \
  /nix/store/8n32v013dkzsad652kq61gccjw8hkm54-stardust-xr-kiara-0-unstable-2024-07-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410775-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l4kxry3gvddbcmjnj18cxb8qzmaw3l9f-niri-25.05.1 \
  /nix/store/pw9ggqdfhx4k3p7jsmmvc3x52c6qdgdf-stardust-xr-kiara-0-unstable-2024-07-13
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
