From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: fix build on aarch64
Date: Sun, 22 Jun 2025 14:19:44 +0000
Message-ID: <418997.c2994242304@nixpkgs.nixlore.dev>
In-Reply-To: <418997@nixpkgs.nixlore.dev>
References: <418997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418997#issuecomment-2994242304
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418997`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15807373032

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418997-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2rnbxki3pp2r8b62jgvy0cr8g11zx4i7-ytdl-sub-2025.06.19.post1 \
  /nix/store/39m5q6a48mcfvlnfrbkapapl15kqzl99-ytdl-sub-2025.06.19.post1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418997-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8ydazfxgjdw77r87c63w61xzm5nc7p6h-ytdl-sub-2025.06.19.post1 \
  /nix/store/b92kkjd6ayc170gm3m5k6khbl0grs6fp-ytdl-sub-2025.06.19.post1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418997-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dz70j4qnbds4fp1fb2z0xykbgsjc3mq6-ytdl-sub-2025.06.19.post1 \
  /nix/store/62v8hfvrfi5lfqarba6wckh0fspq1ann-ytdl-sub-2025.06.19.post1-dist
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
