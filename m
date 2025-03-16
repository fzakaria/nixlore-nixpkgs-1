From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnetcdf: mark supported on darwin
Date: Sun, 16 Mar 2025 02:04:25 +0000
Message-ID: <390257.c2727124825@nixpkgs.nixlore.dev>
In-Reply-To: <390257@nixpkgs.nixlore.dev>
References: <390257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390257#issuecomment-2727124825
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390257`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13878667988

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390257-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6w6flzds98n8s818mwnhhpjxr2smldgn-pnetcdf-1.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-390257-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/16zx2qwz0j4hsprmrz1f2rcs2rm2znpv-pnetcdf-1.14.0
```
---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- pnetcdf

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pnetcdf
