From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: 0.2.46 -> 0.2.47
Date: Sat, 01 Feb 2025 18:45:48 +0000
Message-ID: <378600.c2629066054@nixpkgs.nixlore.dev>
In-Reply-To: <378600@nixpkgs.nixlore.dev>
References: <378600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378600#issuecomment-2629066054
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 378600`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13091380118

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378600-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/izaq0avinqacff0zkp10mcma5xx6hvg3-cargo-show-asm-0.2.47 \
  /nix/store/8lbsk8miw4fipns0nlcxm7nl35c5h9j9-irust-1.71.30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-378600-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d2hggbrr8kidswssd1f97rf3gd849mnn-cargo-show-asm-0.2.47 \
  /nix/store/lh60lc0hqkbm84dcfjcm5nv66q3qwpd0-irust-1.71.30
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378600-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8h0rs522nw98f28vb90h0jhsh9mywqmv-cargo-show-asm-0.2.47
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-378600-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yxqcq0f6l2s8mysmfd9f3hzrg6gj414r-cargo-show-asm-0.2.47
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cargo-show-asm
- irust

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cargo-show-asm
- irust

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- irust

  :white_check_mark: 1 package built:

- cargo-show-asm

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- irust

  :white_check_mark: 1 package built:

- cargo-show-asm
