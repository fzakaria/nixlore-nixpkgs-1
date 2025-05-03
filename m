From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vice: fix pulseaudio support missing (#403507)
Date: Sat, 03 May 2025 15:43:30 +0000
Message-ID: <403604.c2848680984@nixpkgs.nixlore.dev>
In-Reply-To: <403604@nixpkgs.nixlore.dev>
References: <403604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403604#issuecomment-2848680984
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403604`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14812246354

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403604-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fnd2bavbfpz79nnw1awwpsyz144dkrpi-vice-3.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403604-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jmxsn16jk142lbq90f17xzpm674y1h92-vice-3.9
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- vice

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- vice
