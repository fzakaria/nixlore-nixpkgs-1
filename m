From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: 0-unstable-2025-07-08 -> 0-unstable-2025-07-11
Date: Mon, 14 Jul 2025 09:22:08 +0000
Message-ID: <425020.c3068595724@nixpkgs.nixlore.dev>
In-Reply-To: <425020@nixpkgs.nixlore.dev>
References: <425020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425020#issuecomment-3068595724
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425020`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16262458412

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425020-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/169bmpznn1swf5ricm3jc0765bc7shsk-attic-0-unstable-2025-07-11 \
  /nix/store/jyrwhgkzj7gb0dgp6c1pykbar14nchfd-attic-0-unstable-2025-07-11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425020-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4py5bc8gwjnrs0hav74l4is4zqgjalgg-attic-0-unstable-2025-07-11 \
  /nix/store/gffcr4kl5ls2kxvd5sk4rrk60c4m05ih-attic-0-unstable-2025-07-11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425020-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mwg6cw9dism0w7c69mw73bhjdhrrdx25-attic-0-unstable-2025-07-11 \
  /nix/store/61anzcn1xjldcq6dzamz8x7799mryp40-attic-0-unstable-2025-07-11
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- attic-client
- attic-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- attic-client
- attic-server

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- attic-client
- attic-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- attic-client
- attic-server
