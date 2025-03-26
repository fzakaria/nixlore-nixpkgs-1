From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.7.7 -> 0.7.8
Date: Wed, 26 Mar 2025 21:34:53 +0000
Message-ID: <393515.c2755797595@nixpkgs.nixlore.dev>
In-Reply-To: <393515@nixpkgs.nixlore.dev>
References: <393515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393515#issuecomment-2755797595
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393515`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14093786733

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393515-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2nc331q2kiy8ynjcqgjawc9gnwycbpxa-glance-0.7.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393515-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hggpwnp695351mlfwd9n1fggcvd0mr58-glance-0.7.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393515-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yqg2sqr9valr1ymqsv0sqkjn29h6mmfm-glance-0.7.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393515-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jgk520zpfxgcin1jnnmpglv4nfln3plm-glance-0.7.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glance

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- glance

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- glance
