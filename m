From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.difftastic: fix build
Date: Tue, 15 Jul 2025 14:53:35 +0000
Message-ID: <425450.c3073956316@nixpkgs.nixlore.dev>
In-Reply-To: <425450@nixpkgs.nixlore.dev>
References: <425450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425450#issuecomment-3073956316
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425450`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16296301085

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425450-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/429q4z37133zr448fg4hkvny94xa5d6n-difftastic-static-x86_64-unknown-linux-musl-0.64.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425450-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zwnkahibnakdzjkzcvmq37lj1km8hj2c-difftastic-static-aarch64-unknown-linux-musl-0.64.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425450-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mwaws3had975v2pmvagrl8km5jsz0z3a-difftastic-static-arm64-apple-darwin-0.64.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.difftastic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.difftastic

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pkgsStatic.difftastic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pkgsStatic.difftastic
