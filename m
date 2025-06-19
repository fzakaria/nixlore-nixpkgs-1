From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.06.12 -> 2025.06.19.post1
Date: Thu, 19 Jun 2025 10:32:00 +0000
Message-ID: <418128.c2987586365@nixpkgs.nixlore.dev>
In-Reply-To: <418128@nixpkgs.nixlore.dev>
References: <418128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418128#issuecomment-2987586365
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418128`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15755624419

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418128-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dppv2cg3vafvmfapmkga5q2z8l480362-ytdl-sub-2025.06.19.post1 \
  /nix/store/k89l6jsshyk43zrbfjpidi6kjznlnn2l-ytdl-sub-2025.06.19.post1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/166zgg6achm4zjpk0gc96bl1y6jnvwwh-ytdl-sub-2025.06.19.post1 \
  /nix/store/059x09n9fwmp8k2n6kbn0lyvpd5vls3f-ytdl-sub-2025.06.19.post1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418128-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nyz7g1w9dsh3bqgnl6pzhwriv9vd0yw8-ytdl-sub-2025.06.19.post1 \
  /nix/store/hi709pfrfrlnn5gwgsv02l5xph35cld6-ytdl-sub-2025.06.19.post1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
