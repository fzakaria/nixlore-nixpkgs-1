From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.0.2 -> 4.1.0
Date: Wed, 21 May 2025 13:33:12 +0000
Message-ID: <409355.c2897989338@nixpkgs.nixlore.dev>
In-Reply-To: <409355@nixpkgs.nixlore.dev>
References: <409355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409355#issuecomment-2897989338
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409355`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15161428504

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409355-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hk4cxysrb18wbchyvj1a8vlyjbcfbz8x-zipline-4.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409355-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9ai739v45nryjw9dnnrpdbmbp1y70fsg-zipline-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409355-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pmq20nq3kpn5ym10h1j80sirviadx660-zipline-4.1.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zipline

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zipline
