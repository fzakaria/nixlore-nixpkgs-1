From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mike: unstable-2023-05-06 -> 2.1.3
Date: Tue, 28 Jan 2025 21:48:31 +0000
Message-ID: <377110.c2620125079@nixpkgs.nixlore.dev>
In-Reply-To: <377110@nixpkgs.nixlore.dev>
References: <377110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377110#issuecomment-2620125079
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377110`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13019935722

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377110-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/96z13xzj07j6pljl768cwl2j1zhlgpb2-python3.12-mike-2.1.3 \
  /nix/store/64a3s4277y7vx4vjyvjk8djrjpkcc6h1-python3.12-mike-2.1.3-dist \
  /nix/store/qbm8v56cjxkd3nklwcq6zms9halman8v-python3.13-mike-2.1.3 \
  /nix/store/vbck1iiwyq0fnbk7pmkrwcp040l6kgdv-python3.13-mike-2.1.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377110-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1m0is3vc40jfr9a7mxqrcx5j450a0mjs-python3.12-mike-2.1.3 \
  /nix/store/cicdsk1zajphlfc4m1bpwyjdzj6n6alb-python3.12-mike-2.1.3-dist \
  /nix/store/d81azk9rm6yl2skq554qqyynk1ril9vs-python3.13-mike-2.1.3 \
  /nix/store/gnd5lszpf3dg55w09akj9khinqnh076n-python3.13-mike-2.1.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377110-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yzg5hyhibhp3q0z00m2cvcprsjpfj8x3-python3.13-mike-2.1.3 \
  /nix/store/ivzf0b8dh27ms5wyzf31yp13by773dbm-python3.13-mike-2.1.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377110-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/msp6g8ci2qxykcfw14a74vmyqv974yys-python3.12-mike-2.1.3 \
  /nix/store/lwijpy4jy35f7gfv5z33gsmfvic9jh1v-python3.12-mike-2.1.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mike (python312Packages.mike)
- mike.dist (python312Packages.mike.dist)
- python313Packages.mike
- python313Packages.mike.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mike (python312Packages.mike)
- mike.dist (python312Packages.mike.dist)
- python313Packages.mike
- python313Packages.mike.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- mike (python312Packages.mike)
- mike.dist (python312Packages.mike.dist)

  :white_check_mark: 2 packages built:

- python313Packages.mike
- python313Packages.mike.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.mike
- python313Packages.mike.dist

  :white_check_mark: 2 packages built:

- mike (python312Packages.mike)
- mike.dist (python312Packages.mike.dist)
