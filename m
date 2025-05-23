From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rusty-man: modernize, adopt
Date: Fri, 23 May 2025 23:42:20 +0000
Message-ID: <410344.c2906034533@nixpkgs.nixlore.dev>
In-Reply-To: <410344@nixpkgs.nixlore.dev>
References: <410344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410344#issuecomment-2906034533
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410344`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15220961928

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410344-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/39fqmh50imakyv0sjakn5j55z7p4x684-rusty-man-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410344-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aac78gsyxask2pfcw653pcgdqy1z0483-rusty-man-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410344-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8vxvclxjds0v952xbkj06plb2qyphzla-rusty-man-0.5.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- rusty-man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- rusty-man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rusty-man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rusty-man
