From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] attic-client: 0-unstable-2025-07-01 -> 0-unstable-2025-07-08, use nix 2.28, fix updateScript
Date: Tue, 08 Jul 2025 23:11:11 +0000
Message-ID: <423483.c3050528043@nixpkgs.nixlore.dev>
In-Reply-To: <423483@nixpkgs.nixlore.dev>
References: <423483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423483#issuecomment-3050528043
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423483`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16156015668

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423483-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yp2g62ixw37apnb8jjvj4asvs059k8qr-attic-0-unstable-2025-07-08 \
  /nix/store/04c2lnk0wsmx36gw84b9wyxvxflnpj8f-attic-0-unstable-2025-07-08
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423483-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fpm3h3ckbrql25pjanzkqna4bhc9ysi6-attic-0-unstable-2025-07-08 \
  /nix/store/blhnbnfwj91m343sf0z207qbgb2k0inf-attic-0-unstable-2025-07-08
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-423483-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4qc75cavbvamb5zgcbhfflb3xvfg5mc6-attic-0-unstable-2025-07-08 \
  /nix/store/zbmcfk75gfnmsqq5mqk7h8zdrdz5bs42-attic-0-unstable-2025-07-08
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
