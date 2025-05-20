From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] synapse-admin-etkecc: 0.10.4-etke40 -> 0.10.4-etke41
Date: Tue, 20 May 2025 17:31:58 +0000
Message-ID: <409129.c2895285658@nixpkgs.nixlore.dev>
In-Reply-To: <409129@nixpkgs.nixlore.dev>
References: <409129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409129#issuecomment-2895285658
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409129`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15143861426

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409129-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bn39b3h7x511qmwlnicdab28b003vi8q-synapse-admin-etkecc-0.10.4-etke41
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409129-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bwlha8g5l20g9jwdx0c2zyp4pxilchyj-synapse-admin-etkecc-0.10.4-etke41
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409129-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m11hwiiqk4mq1bs1l90x8hvqkmfnnsbz-synapse-admin-etkecc-0.10.4-etke41
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
