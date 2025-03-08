From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Sat, 08 Mar 2025 00:00:48 +0000
Message-ID: <384975.c2707750090@nixpkgs.nixlore.dev>
In-Reply-To: <384975@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#issuecomment-2707750090
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384975`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13731453158

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384975-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1il9knrwvry5pljf62bz4l9n92hdfb6h-starpu-1.4.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384975-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zvvy50ydczfa71gi533v1rddmvdkw9yp-starpu-1.4.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- starpu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- starpu

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- starpu

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- starpu
