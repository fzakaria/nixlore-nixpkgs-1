From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 18.0.0 -> 18.0.1
Date: Wed, 21 May 2025 23:57:09 +0000
Message-ID: <409536.c2899530009@nixpkgs.nixlore.dev>
In-Reply-To: <409536@nixpkgs.nixlore.dev>
References: <409536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409536#issuecomment-2899530009
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409536`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15174816116

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409536-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i9mv0qwc669xp369q5132wz30wp457lv-gitaly-18.0.1 \
  /nix/store/795lw6nbz4jm14wdpi9vjsddcx7aypxq-gitlab-container-registry-4.22.0 \
  /nix/store/q1p77f2536rbymcb52g8f11h10rm0prg-gitlab-ee-18.0.1 \
  /nix/store/067r244sdf2rlg2p9yx992a6d8av2w89-gitlab-pages-18.0.1 \
  /nix/store/1i9qycg6dvpf27vrv701nqpqa6lnbmwg-gitlab-shell-14.42.0 \
  /nix/store/imh6h52n6lbm7inxi0z0hn3wmk03sc8s-gitlab-workhorse-18.0.1 \
  /nix/store/rwsjm3bmpq5arzhzdchf9xvx98z3h78w-gitlab-18.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409536-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zyl41b47l2wznaf2ni92wi56nqgi68z8-gitaly-18.0.1 \
  /nix/store/465n4qybqv5prxhh4gm148c8897pvp2v-gitlab-pages-18.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409536-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lppbif169fk5qkvkvz24fj0zi9mjhzd0-gitlab-pages-18.0.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- gitaly
- gitlab
- gitlab-container-registry
- gitlab-ee
- gitlab-pages
- gitlab-shell
- gitlab-workhorse

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-container-registry

  :white_check_mark: 2 packages built:

- gitaly
- gitlab-pages

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-container-registry

  :white_check_mark: 1 package built:

- gitlab-pages
