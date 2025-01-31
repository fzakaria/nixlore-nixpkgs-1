From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue: 0.11.2 -> 0.12.0
Date: Fri, 31 Jan 2025 23:20:46 +0000
Message-ID: <378363.c2628556241@nixpkgs.nixlore.dev>
In-Reply-To: <378363@nixpkgs.nixlore.dev>
References: <378363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378363#issuecomment-2628556241
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378363`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13082350126

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378363-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4sr0c4mwswxa3vjhiqb2bx2pg2sirl3y-cue-0.12.0 \
  /nix/store/i8m9knpda7bkig98l5rh1gmqk0fk6y6s-cue-validation
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378363-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vhcx2s4hf9fn00va9npkijrw4mpbgsfv-cue-0.12.0 \
  /nix/store/jp2dmfav3qcjmmlfmflmbn5c9fkm0rgm-cue-validation
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378363-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2bpdrfq08zxzllkrg33znnzy1a1a4ncc-cue-0.12.0 \
  /nix/store/xx8vdz05j9slj7al346ghqdh2nl9wm83-cue-validation
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378363-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ii9b75dfm7yrqf2ghsd5ky5jrd1sj1wm-cue-0.12.0 \
  /nix/store/pywwd96bzw5alcm8k26zwj5nwg9ik79i-cue-validation
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cue
- tests.cue-validation

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cue
- tests.cue-validation

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- cue
- tests.cue-validation

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- cue
- tests.cue-validation
