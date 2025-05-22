From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tokei: modernize, adopt
Date: Thu, 22 May 2025 21:56:19 +0000
Message-ID: <409910.c2902664010@nixpkgs.nixlore.dev>
In-Reply-To: <409910@nixpkgs.nixlore.dev>
References: <409910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409910#issuecomment-2902664010
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409910`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15197414960

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409910-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2fl9n996a7dv6dgk31ys2z6n6jq31rir-tokei-13.0.0-alpha.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409910-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6gp6v3jyivwg3v9z8gr5h0vkjqfv8015-tokei-13.0.0-alpha.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409910-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xdblm1nvkw7xfpkc6mk5qlfxki2b4m4g-tokei-13.0.0-alpha.8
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
