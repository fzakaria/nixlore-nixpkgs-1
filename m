From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] ncdu: move to by-name, add updateScript, adopt
Date: Sun, 01 Jun 2025 01:31:11 +0000
Message-ID: <412795.c2926255244@nixpkgs.nixlore.dev>
In-Reply-To: <412795@nixpkgs.nixlore.dev>
References: <412795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412795#issuecomment-2926255244
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412795`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15369480101

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412795-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nj6nfnr508pabxh6wby7nb714snnly0n-ncdu-2.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412795-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6xjrcy5c1x0vdpjs7wm3rd3pgq6viis8-ncdu-2.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-412795-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6hbm7dk6xhp3fhwhqfpa5invsrrd3ifi-ncdu-2.8.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
