From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.containers: 3.15 -> 3.16
Date: Wed, 28 May 2025 02:50:28 +0000
Message-ID: <411552.c2914729595@nixpkgs.nixlore.dev>
In-Reply-To: <411552@nixpkgs.nixlore.dev>
References: <411552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411552#issuecomment-2914729595
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411552`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15290154358

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411552-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4n3sdczflkrj59fxndwxdn3zxkkgyyjv-ocaml5.3.0-docfd-11.0.1 \
  /nix/store/vd1v609570ylh7h14qn2wvqir6b2ps4z-ocaml5.3.0-msat-bin-0.9.1 \
  /nix/store/4lq09b003c9xdag7kmiwrkqla60jmn1f-ocaml5.3.0-soupault-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411552-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/h0i685kiqi0gzb73j8da73kh632mv0sr-ocaml5.3.0-docfd-11.0.1 \
  /nix/store/q666w0iahq6aar6fiq86fzm35b9r3jrf-ocaml5.3.0-msat-bin-0.9.1 \
  /nix/store/f5k2l62gq5sgncx9gxdpln8w61wcva6g-ocaml5.3.0-soupault-5.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411552-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jyrjakl5fynmhz7wrni57136z5h7vik3-ocaml5.3.0-docfd-11.0.1 \
  /nix/store/ypp2a580jbvj0y2ziq2pmw98nhmdxw7k-ocaml5.3.0-msat-bin-0.9.1 \
  /nix/store/ib0h4dv9v9ilm24zlfnpfwkj5d8ra54m-ocaml5.3.0-soupault-5.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411552-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/crhy8da07vr1pxbi1wsqb7yilf6sglpl-ocaml5.3.0-docfd-11.0.1 \
  /nix/store/5i93y5a0fsx7q02rna0n8d2cg0jp1swf-ocaml5.3.0-msat-bin-0.9.1 \
  /nix/store/b9mdl68m9vms4lcc6h0w0yd7k3ldi03p-ocaml5.3.0-soupault-5.0.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- docfd
- msat
- soupault

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- docfd
- msat
- soupault

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- docfd
- msat
- soupault

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- docfd
- msat
- soupault
