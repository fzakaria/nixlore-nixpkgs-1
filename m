From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adept: init at 2.1.1
Date: Thu, 30 Jan 2025 13:54:29 +0000
Message-ID: <377952.c2624582197@nixpkgs.nixlore.dev>
In-Reply-To: <377952@nixpkgs.nixlore.dev>
References: <377952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377952#issuecomment-2624582197
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377952`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13053671308

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377952-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/varlxizwvqx5c18i7y2pp8irzwivybbs-adept-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377952-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lhp32yjxl3dr8h41lv8jcdhrz3l7shr3-adept-2.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377952-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vhsx10ii7yv0n6ycwg04qd25502m9as1-adept-2.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377952-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kskcys8b8zarn3qs13ix7kc20fgcyqjf-adept-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adept

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adept

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- adept

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- adept
