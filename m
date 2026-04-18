From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.debug: init at 1.11.1
Date: Sat, 18 Apr 2026 18:40:34 +0000
Message-ID: <419286.c4274339423@nixpkgs.nixlore.dev>
In-Reply-To: <419286@nixpkgs.nixlore.dev>
References: <419286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419286#issuecomment-4274339423
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419286`
Commit: [`40bb0eb34b0bd7fc8c8ae5683d693f1dbd5250a0`](https://github.com/NixOS/nixpkgs/commit/40bb0eb34b0bd7fc8c8ae5683d693f1dbd5250a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40bb0eb34b0bd7fc8c8ae5683d693f1dbd5250a0..pull/419286/head))
Merge: [`13bdf0819d5720d3b3a71f3b7b18cd92feba3790`](https://github.com/NixOS/nixpkgs/commit/13bdf0819d5720d3b3a71f3b7b18cd92feba3790)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24611213471

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419286-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7kpzz5922yv98pwp365bb82bnz7mr4hn-ruby3.4-debug-1.11.1 \
  /nix/store/qgmz5s34j42k9kkip05xkc8i55hbfky2-ruby3.3-debug-1.11.1 \
  /nix/store/vdwyvvyyax9wra45cbk3lzrny3xcri5g-ruby4.0-debug-1.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419286-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kllkl65xrgsf4qv3kih18cyii8a32abk-ruby3.4-debug-1.11.1 \
  /nix/store/gb5wvalyjkgzaracfqqvh4l5kkmxgypg-ruby3.3-debug-1.11.1 \
  /nix/store/cfgaxsdrdgd6236j3y3pxqbc70lin2cy-ruby4.0-debug-1.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419286-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/inab1vlj091sf7sd5bqbvm5xj3iabblx-ruby3.3-debug-1.11.1 \
  /nix/store/mxwl8nw3jiv2iiz96dgdx7n1b35rmpxr-ruby4.0-debug-1.11.1 \
  /nix/store/qdk1hg5smhcgc5k4x4f0raplwnsx4dcn-ruby3.4-debug-1.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419286-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9b9mrjld5rnm776sw24x4fxsq6nfw3di-ruby3.3-debug-1.11.1 \
  /nix/store/7s15vflbdwqdani590vvnlj3rlfkwci9-ruby4.0-debug-1.11.1 \
  /nix/store/r6227584vg0p3kpxajmb7nwfij501qpp-ruby3.4-debug-1.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rubyPackages.debug (rubyPackages_3_4.debug)
- rubyPackages_3_3.debug
- rubyPackages_4_0.debug

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rubyPackages.debug (rubyPackages_3_4.debug)
- rubyPackages_3_3.debug
- rubyPackages_4_0.debug

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- rubyPackages.debug (rubyPackages_3_4.debug)
- rubyPackages_3_3.debug
- rubyPackages_4_0.debug

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- rubyPackages.debug (rubyPackages_3_4.debug)
- rubyPackages_3_3.debug
- rubyPackages_4_0.debug
