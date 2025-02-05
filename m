From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Wed, 05 Feb 2025 23:42:57 +0000
Message-ID: <379477.c2638283823@nixpkgs.nixlore.dev>
In-Reply-To: <379477@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#issuecomment-2638283823
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 379477`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13168600663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379477-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ddisr3p5pwi82riz2yd0l3srj0692p8c-iwe-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-379477-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bbljlcvl9agy9a9lva2pv6izlhg00ray-iwe-0.0.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379477-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mrd3zg93f6mn9y8kyc8v9i3mh7397jdm-iwe-0.0.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-379477-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5aq9mzh0r1zpamrcmry6p056hv0c3b7v-iwe-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iwe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iwe

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- iwe

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- iwe
