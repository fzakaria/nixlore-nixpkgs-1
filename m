From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: init at 1.14.2
Date: Sat, 22 Mar 2025 17:22:02 +0000
Message-ID: <391924.c2745375464@nixpkgs.nixlore.dev>
In-Reply-To: <391924@nixpkgs.nixlore.dev>
References: <391924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391924#issuecomment-2745375464
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391924`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14010729669

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-391924-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lc27bhhv08qv1yw1cr86snyp26j203wz-anubis-1.14.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-391924-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vavm2z76km8znsa263is2cpag518jbw5-anubis-1.14.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-391924-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/brjapr208bhan7gwicj44a05pkrmnr20-anubis-1.14.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-391924-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vfr5bx4sdqgz5f87b0ihvmgchzvild66-anubis-1.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- anubis
