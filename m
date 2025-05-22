From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xh: modernize, adopt
Date: Thu, 22 May 2025 21:58:29 +0000
Message-ID: <409911.c2902669077@nixpkgs.nixlore.dev>
In-Reply-To: <409911@nixpkgs.nixlore.dev>
References: <409911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409911#issuecomment-2902669077
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409911`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15197479164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409911-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vjkdk9jb7naqqbgs0i8hah9ch0lrrw9d-xh-0.24.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409911-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fxj6iga8qwvcjjagk51zhz02584fbb2g-xh-0.24.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409911-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0f74f5y0iy4791wrq810sgpf0z2psbsc-xh-0.24.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- xh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xh
