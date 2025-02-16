From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] koto-ls: init at 0.15.0
Date: Sun, 16 Feb 2025 22:03:46 +0000
Message-ID: <382646.c2661638854@nixpkgs.nixlore.dev>
In-Reply-To: <382646@nixpkgs.nixlore.dev>
References: <382646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382646#issuecomment-2661638854
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382646`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13359139647

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382646-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kj91xb4nq62zkqbl33fwknnwa8j3yk66-koto-ls-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-382646-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kjrixh3r7h3mpdpig1c1360h0010s308-koto-ls-0.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382646-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wxwdy76ykf2asphswb87brfbd211c46y-koto-ls-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-382646-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vhfpnv7bhp1dfwlv5m9i8z7rci8jrzb3-koto-ls-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koto-ls

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- koto-ls

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- koto-ls
