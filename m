From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-blosc: 1.0.0 -> 1.0.1
Date: Sat, 07 Jun 2025 17:02:05 +0000
Message-ID: <414791.c2952755484@nixpkgs.nixlore.dev>
In-Reply-To: <414791@nixpkgs.nixlore.dev>
References: <414791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414791#issuecomment-2952755484
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#414791](https://github.com/NixOS/nixpkgs/pull/414791)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414791 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15509858750

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414791-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vzwbj6gndnfrk9v11wx1z8p6bya1l5g8-hdf5-blosc-1.0.1 \
  /nix/store/adydjaxjwcymi859bw1klzvyyhz12c4j-hdf5-blosc-1.0.1-dev \
  /nix/store/kvd60ajys7qm333fbqjas7jf8yvabg69-hdf5-blosc-1.0.1-plugin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414791-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mmkilsihlkp0l330gv9j9zgpgs2m89wh-hdf5-blosc-1.0.1 \
  /nix/store/wgmyqfbds2yahi4gsnsha4j02hdn2d28-hdf5-blosc-1.0.1-dev \
  /nix/store/dabqbx2qc7zir219aczh9437mb8rsjl4-hdf5-blosc-1.0.1-plugin
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414791-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3597zs1wrdpgslccn5ynd1pnbizplq5g-hdf5-blosc-1.0.1 \
  /nix/store/vf787kvwwiwyv2kl10kkk45p68y0mazh-hdf5-blosc-1.0.1-dev \
  /nix/store/n26x62kpspa0v55lfgb1b02jjg3p04zg-hdf5-blosc-1.0.1-plugin
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414791-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d1qydyari350q0fg34wlfvlddjqc2hyx-hdf5-blosc-1.0.1 \
  /nix/store/fcqs4ml27zhpiqahpnxx4x48dfjqd27i-hdf5-blosc-1.0.1-dev \
  /nix/store/q0rii71ppxdymrpxhr5wl0wdzl7hpzna-hdf5-blosc-1.0.1-plugin
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- hdf5-blosc
- hdf5-blosc.dev
- hdf5-blosc.plugin

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- hdf5-blosc
- hdf5-blosc.dev
- hdf5-blosc.plugin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- hdf5-blosc
- hdf5-blosc.dev
- hdf5-blosc.plugin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- hdf5-blosc
- hdf5-blosc.dev
- hdf5-blosc.plugin
