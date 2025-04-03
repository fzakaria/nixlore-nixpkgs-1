From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.0.1 -> 4.0.2
Date: Thu, 03 Apr 2025 01:33:11 +0000
Message-ID: <395627.c2774105837@nixpkgs.nixlore.dev>
In-Reply-To: <395627@nixpkgs.nixlore.dev>
References: <395627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395627#issuecomment-2774105837
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395627`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14232789582

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395627-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2z3hjym41mjgq44sgxax2xr28lvq0fjy-zipline-4.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395627-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5ja49g9zd3ww745wi2rvli6wqyj0yk1x-zipline-4.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395627-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s6fr8bj73v3yhm1rcpifdxxwkyg580r4-zipline-4.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395627-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h2y3dfgbw3xijzw60wldp8fws5gm03bc-zipline-4.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- zipline

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zipline
