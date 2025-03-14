From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rtslib-fb: rename from python3Packages.rtslib, 2.2.0 -> 2.2.2, refactor
Date: Fri, 14 Mar 2025 20:07:29 +0000
Message-ID: <389906.c2725646513@nixpkgs.nixlore.dev>
In-Reply-To: <389906@nixpkgs.nixlore.dev>
References: <389906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389906#issuecomment-2725646513
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389906`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13864397116

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389906-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m1pvbw7sh14n024alkd9zkrp7sx5pia0-python3.12-rtslib-fb-2.2.2 \
  /nix/store/f07bxsy2fbdr45vwax57b2d21qfk6ls3-python3.12-rtslib-fb-2.2.2-dist \
  /nix/store/paq25fz4hn659vzdxpbfq7ngxq1fgh29-python3.13-rtslib-fb-2.2.2 \
  /nix/store/35khg1qlc7dnfkr28swrspd9gaksbzqv-python3.13-rtslib-fb-2.2.2-dist \
  /nix/store/jl8si9as8cp3xsrbgfs1k3ibgpivj1k0-targetcli-2.1.58 \
  /nix/store/xzmd5iwa197msgn6zv2yzdy453c67z70-targetcli-2.1.58-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389906-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7bm8cipd6w0vi65dm3aybrvjg7dnzrwy-python3.12-rtslib-fb-2.2.2 \
  /nix/store/3pyyisdw1p148j4l7kp83aj9pnp0jyjb-python3.12-rtslib-fb-2.2.2-dist \
  /nix/store/b1fn6r72lqh2rq8flnb3ll1m3qlldz5v-python3.13-rtslib-fb-2.2.2 \
  /nix/store/bqjxvi20ml3fkydmp8scm9sp6zaw41a5-python3.13-rtslib-fb-2.2.2-dist \
  /nix/store/wy925mm4qq382743m0gbzggmj6wr6riv-targetcli-2.1.58 \
  /nix/store/ahnvf2c7gpbq7bnwjc517msgygf4plic-targetcli-2.1.58-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.rtslib-fb
- python312Packages.rtslib-fb.dist
- python313Packages.rtslib-fb
- python313Packages.rtslib-fb.dist
- targetcli
- targetcli.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.rtslib-fb
- python312Packages.rtslib-fb.dist
- python313Packages.rtslib-fb
- python313Packages.rtslib-fb.dist
- targetcli
- targetcli.dist
