From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-cola: 4.10.1 -> 4.11.0 and refactor
Date: Wed, 05 Feb 2025 00:08:07 +0000
Message-ID: <379443.c2635404229@nixpkgs.nixlore.dev>
In-Reply-To: <379443@nixpkgs.nixlore.dev>
References: <379443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379443#issuecomment-2635404229
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379443`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13147190615

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379443-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wgp9pbkvsw84z13awnbll91dgs12pcpf-git-cola-4.11.0 \
  /nix/store/nfpk8lfga8dz64vkkfy73zs2axzci1j2-git-cola-4.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379443-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1pvnpjbs6cclayzys7487280im4gr6z4-git-cola-4.11.0 \
  /nix/store/p90hfdrbklyzjn1scc9p5x0yvcrpadlh-git-cola-4.11.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379443-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4p2hiiz3qs4w3wlf1l7v230jyvy48vnh-git-cola-4.11.0 \
  /nix/store/b86vvv4i7vx278r7n9m7z4r6qkhkrch2-git-cola-4.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379443-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hfvi22dj7cqgbssh9pyjhbnj22n7hdwq-git-cola-4.11.0 \
  /nix/store/ax5akgm9c3c9wrn1ngxbwiaiq273smn3-git-cola-4.11.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist
