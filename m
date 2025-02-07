From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.20.19 -> 0.20.20
Date: Fri, 07 Feb 2025 20:12:45 +0000
Message-ID: <380012.c2644035474@nixpkgs.nixlore.dev>
In-Reply-To: <380012@nixpkgs.nixlore.dev>
References: <380012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380012#issuecomment-2644035474
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 380012`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13207113956

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-380012-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jnzds3wjb7k1kjwm0f9fm1ixjd2gj7bv-eza-0.20.20 \
  /nix/store/71ssal5px1sqg497i9vxmkr4q24nr0px-eza-0.20.20-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-380012-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m5ma428gyvs55bkfc0pcj5rr3p6fzzs8-eza-0.20.20 \
  /nix/store/9bhj7a9xjjd7wpy7si95mhpykg7gbzqx-eza-0.20.20-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-380012-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/70ab2rgq8489wcrpnbs40m27s9qlljd5-eza-0.20.20 \
  /nix/store/cig1i7wnd1yqxrr5gw9h0hcmjm5pxqjx-eza-0.20.20-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-380012-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ygikhs2m0c22r21742hhnrfdpbprbglg-eza-0.20.20 \
  /nix/store/bcfvj7rldi0m03wwalvp36kaf13yzsdz-eza-0.20.20-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- eza
- eza.man

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- eza
- eza.man
