From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] tokei: fix failed downcast to NumberFormatStyle when parsing argument
Date: Sun, 08 Jun 2025 21:56:25 +0000
Message-ID: <415114.c2954293921@nixpkgs.nixlore.dev>
In-Reply-To: <415114@nixpkgs.nixlore.dev>
References: <415114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415114#issuecomment-2954293921
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415114`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15522847396

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415114-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x3zwhjihzb4gf65g6nvyn3zmzhc5fbz6-tokei-13.0.0-alpha.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415114-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i93iv2pyyrg2pd1an46f5dm40b38s6g9-tokei-13.0.0-alpha.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415114-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5jds1l32zkhwiqi9s6xg52dxy0dcg5ih-tokei-13.0.0-alpha.8
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei
