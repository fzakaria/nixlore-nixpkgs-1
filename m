From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garble: 0.14.1 -> 0.14.2
Date: Sat, 24 May 2025 09:20:32 +0000
Message-ID: <403866.c2906689297@nixpkgs.nixlore.dev>
In-Reply-To: <403866@nixpkgs.nixlore.dev>
References: <403866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403866#issuecomment-2906689297
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403866`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15225606277

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403866-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hnaaarbqr4dq9k19nbnaf9yfh741pvzf-garble-0.14.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-403866-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ry46q98p6mpif67j6b85xh6hk3c97nky-garble-0.14.2
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- garble

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- garble

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- garble

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- garble
