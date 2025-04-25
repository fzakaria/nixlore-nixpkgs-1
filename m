From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glab: 1.55.0 -> 1.56.0
Date: Fri, 25 Apr 2025 22:48:50 +0000
Message-ID: <401337.c2831559122@nixpkgs.nixlore.dev>
In-Reply-To: <401337@nixpkgs.nixlore.dev>
References: <401337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401337#issuecomment-2831559122
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401337`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14674698620

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401337-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5r7cdqkzp30bjqm6j08cfrfx8286ad04-glab-1.56.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401337-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1nz4wy0ihn1kpvm1s0wbs22m041lwlsq-glab-1.56.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401337-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x5ik9xrsbc8cybmvnga142ip5cylzqkd-glab-1.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glab

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- glab

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- glab
