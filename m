From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2025.4.22
Date: Tue, 01 Apr 2025 01:20:05 +0000
Message-ID: <395047.c2767782812@nixpkgs.nixlore.dev>
In-Reply-To: <395047@nixpkgs.nixlore.dev>
References: <395047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395047#issuecomment-2767782812
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 395047`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14184774757

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395047-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wzpshbx7y9lg2yjdd60ks4g38fg4swys-olivetin-2025.3.28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-395047-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d1dv0kyrwcymdmzfqc3ln95m5a6sqi4h-olivetin-2025.3.28
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395047-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x7wzwyx7lj70lki70q2bjwkqr9nws1w5-olivetin-2025.3.28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-395047-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1i1ixabnnh9j9j5dhvx5z02iskk6nc6m-olivetin-2025.3.28
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- olivetin
