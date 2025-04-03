From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jnv: modernize
Date: Thu, 03 Apr 2025 15:47:46 +0000
Message-ID: <395272.c2776241142@nixpkgs.nixlore.dev>
In-Reply-To: <395272@nixpkgs.nixlore.dev>
References: <395272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395272#issuecomment-2776241142
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395272`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14247029079

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395272-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h64aivq9iipdgn5bk3rfsmly8gs4ji6m-jnv-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395272-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i8brfjfp2x2d3zgd0p6clhcajngl0kbx-jnv-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395272-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r94gr3ij7gkfr62k70z7zs9wm3wpf90f-jnv-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395272-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c50j3y7nwggpn108pgabsp1f9dc6jbdw-jnv-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jnv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jnv

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- jnv

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- jnv
