From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages_2_4.mod_timestamp: fix build with gcc 14
Date: Tue, 10 Jun 2025 14:41:56 +0000
Message-ID: <415590.c2959528369@nixpkgs.nixlore.dev>
In-Reply-To: <415590@nixpkgs.nixlore.dev>
References: <415590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415590#issuecomment-2959528369
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on all platforms:

## `nixpkgs-review` result for [#415590](https://github.com/NixOS/nixpkgs/pull/415590)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415590 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15562506830

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1nncnzi11ahgllv3g2qwxmygdalb9lxp-mod_timestamp-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4wflh0dn2rg52qs1l0kcinw8krnbgv3l-mod_timestamp-0.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415590-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6ydns7cvy3z7g4g5mgvlc9pxd0cv0i7q-mod_timestamp-0.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-415590-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yyslq1rbqm3hsywbzlxignh6ra6mvq8i-mod_timestamp-0.2.3
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
