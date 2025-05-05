From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: 0.5.3 -> 0.5.3-unstable-2025-05-05
Date: Mon, 05 May 2025 19:54:36 +0000
Message-ID: <404456.c2852182739@nixpkgs.nixlore.dev>
In-Reply-To: <404456@nixpkgs.nixlore.dev>
References: <404456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404456#issuecomment-2852182739
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404456`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14844640101

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404456-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b5xybd0d97fy7vdr0wb21h03q8hqqmkw-proksi-0.5.3-unstable-2025-05-05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404456-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gy2qcdpfkylvljrl6x9ay2r8naq806f6-proksi-0.5.3-unstable-2025-05-05
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-404456-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rm13aqxm9l131m79xr6559c2bkvyhwwp-proksi-0.5.3-unstable-2025-05-05
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proksi
