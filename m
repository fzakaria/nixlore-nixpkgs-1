From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[Backport_release-25.05]_radicle-node:_1.1_?= =?utf-8?q?=E2=86=92_1.2?=
Date: Mon, 09 Jun 2025 16:50:21 +0000
Message-ID: <415355.c2956347359@nixpkgs.nixlore.dev>
In-Reply-To: <415355@nixpkgs.nixlore.dev>
References: <415355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415355#issuecomment-2956347359
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415355`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15539564069

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415355-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2pjwfpki4wcymdy5gvyq7a1h9v0pixqf-radicle-node-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415355-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zgkxr9kfxmkphhr4a3c6rgdmcwan016d-radicle-node-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415355-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kgn3qza7fn4w7w21y3c1g1mpvm4gbgi4-radicle-node-1.2.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node
