From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check50: init at 3.3.11
Date: Wed, 28 May 2025 00:44:14 +0000
Message-ID: <410911.c2914533328@nixpkgs.nixlore.dev>
In-Reply-To: <410911@nixpkgs.nixlore.dev>
References: <410911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410911#issuecomment-2914533328
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410911`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15288651915

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410911-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7lx1n143d0pyyh7kvfd5fpapg3l11y4v-check50-3.3.11 \
  /nix/store/705ddhsik5wkhc3fjnmar119wnx8z7hl-check50-3.3.11-dist \
  /nix/store/apv356yw6qwxp863v0inwk1vnzqa6hg0-python3.12-lib50-3.0.12 \
  /nix/store/y4dqwm2blwq9indnvir34da7xg4c4gzh-python3.12-lib50-3.0.12-dist \
  /nix/store/psx76br2j1x62ll0if2jk45m2fqr75j1-python3.13-lib50-3.0.12 \
  /nix/store/22ykbd7s2xxwpmdbi2cjl5zqaprd4szc-python3.13-lib50-3.0.12-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-410911-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/x1y9prg8f51cqy3bqibmy5gcgy9v0xz6-check50-3.3.11 \
  /nix/store/635m3pf7vgc169zlbl1iiznbbj8p66vy-check50-3.3.11-dist \
  /nix/store/dgkz7wfad54d9s5b0jgnhd09qdrfllcz-python3.12-lib50-3.0.12 \
  /nix/store/qwjs72g5j2qrd2d3jilm5pw7pshqdb98-python3.12-lib50-3.0.12-dist \
  /nix/store/r31vgy0j763kyg9rsvngbjb1wv09k811-python3.13-lib50-3.0.12 \
  /nix/store/m141wdzhk6dv239igpqqlqvav6x7f6dn-python3.13-lib50-3.0.12-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410911-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7rczaa08gl5cq3hlsms2l3jwkcg2gr1j-check50-3.3.11 \
  /nix/store/rh9pqkk95aq9x5yybsq0j1z7pdarf5sq-check50-3.3.11-dist \
  /nix/store/6lqx10yxa1i8ah079p81f80q3h9ckcln-python3.12-lib50-3.0.12 \
  /nix/store/d10v8kdd1aycw5gxbd4pjildi3fdqsnp-python3.12-lib50-3.0.12-dist \
  /nix/store/7mny9lvy3raj775rcxrcmsd8pf0jl9zm-python3.13-lib50-3.0.12 \
  /nix/store/m8mh77g40s8jx2gq0dx6rfjgcr3xfqdc-python3.13-lib50-3.0.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-410911-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7al8iqlx23s7zrzmqhfs6c5hkxjnl0rp-check50-3.3.11 \
  /nix/store/znd6zrhl963lilbdmzd1yq3w9cj3fkn1-check50-3.3.11-dist \
  /nix/store/1g0glb9ra4fssqc28ci6y6fgnqq53xdr-python3.12-lib50-3.0.12 \
  /nix/store/za07yq880hry77aikhzg7kg7v8v4jp6q-python3.12-lib50-3.0.12-dist \
  /nix/store/r0hzcn2p50m9vxaj678cvznrb107ni8i-python3.13-lib50-3.0.12 \
  /nix/store/kl9r3hla72pgfwk0q5akn9hkpxiv9ga0-python3.13-lib50-3.0.12-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- check50
- check50.dist
- python312Packages.lib50
- python312Packages.lib50.dist
- python313Packages.lib50
- python313Packages.lib50.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- check50
- check50.dist
- python312Packages.lib50
- python312Packages.lib50.dist
- python313Packages.lib50
- python313Packages.lib50.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- check50
- check50.dist
- python312Packages.lib50
- python312Packages.lib50.dist
- python313Packages.lib50
- python313Packages.lib50.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- check50
- check50.dist
- python312Packages.lib50
- python312Packages.lib50.dist
- python313Packages.lib50
- python313Packages.lib50.dist
