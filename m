From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryfetch: init at 0.1.9
Date: Thu, 06 Mar 2025 15:33:37 +0000
Message-ID: <387620.c2704193534@nixpkgs.nixlore.dev>
In-Reply-To: <387620@nixpkgs.nixlore.dev>
References: <387620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387620#issuecomment-2704193534
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 387620`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13702085177

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387620-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/js6p9pqxnjih152b6i5jlgmx24ci2idd-countryfetch-0.1.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387620-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hvyslwb1ms8c6rsndhdwlimzbiy3bnk6-countryfetch-0.1.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387620-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3q2r26y2nyb4n3ppzpl5d5z4rbg42isv-countryfetch-0.1.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387620-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9r1c95qmd5b5850ywv0ji0vjkshjc6n2-countryfetch-0.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- countryfetch

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- countryfetch

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- countryfetch
