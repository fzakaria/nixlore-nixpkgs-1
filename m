From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redu: 0.2.12 -> 0.2.13
Date: Wed, 23 Apr 2025 16:08:20 +0000
Message-ID: <400976.c2824817341@nixpkgs.nixlore.dev>
In-Reply-To: <400976@nixpkgs.nixlore.dev>
References: <400976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400976#issuecomment-2824817341
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 400976`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14622656876

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400976-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d0118b84qqm1a5spqdsyk0r2d5adxpcx-redu-0.2.13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-400976-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9rlpb1cn3n3jbynp4y1j82yw6n0q8srw-redu-0.2.13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-400976-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kmi9pirk8spnc4fzsckhypipq9yzvjjp-redu-0.2.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- redu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- redu

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- redu

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- redu
