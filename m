From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] ytdl-sub: 2025.05.23 -> 2025.06.01.post1, fix updateScript
Date: Thu, 05 Jun 2025 22:23:51 +0000
Message-ID: <414352.c2946577603@nixpkgs.nixlore.dev>
In-Reply-To: <414352@nixpkgs.nixlore.dev>
References: <414352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414352#issuecomment-2946577603
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414352`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15478425012

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414352-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ap5mvmh0ix3dpy5rpr49c890r00w7q2n-ytdl-sub-2025.06.01.post1 \
  /nix/store/4hy0blbp3hrlg3iappr3ap5yiw655nxg-ytdl-sub-2025.06.01.post1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414352-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vs2hpcay7ykqqw8hblx9g0z62lgp8a2q-ytdl-sub-2025.06.01.post1 \
  /nix/store/3hik4zc9fkf0xwbdk6jfi31ivwqykr8a-ytdl-sub-2025.06.01.post1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414352-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0wvc3apdhfb9824dzq6ldc7475x3qg98-ytdl-sub-2025.06.01.post1 \
  /nix/store/d8m78l2f09bbg00gwmk393nq4lf906kq-ytdl-sub-2025.06.01.post1-dist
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
