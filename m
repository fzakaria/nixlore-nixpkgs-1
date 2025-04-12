From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.112.0 -> 1.113.0
Date: Sat, 12 Apr 2025 16:06:52 +0000
Message-ID: <398061.c2798889024@nixpkgs.nixlore.dev>
In-Reply-To: <398061@nixpkgs.nixlore.dev>
References: <398061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398061#issuecomment-2798889024
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398061`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14420041879

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398061-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/h8dpcxx6y1k896k9nfpqdyxiyd05g6zp-circt-1.113.0 \
  /nix/store/k0bzx3ryzsk8xrwfd2f5f0bxz1w5gpw7-circt-1.113.0-dev \
  /nix/store/b8wl469x2c1nkbyhbzzkslgcyh6zbzjl-circt-1.113.0-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-398061-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/gkp0bwgssgywxrm296h6iik95p1jjy8v-circt-1.113.0 \
  /nix/store/b0nw46x40sqq76l938pgsxny7av3g589-circt-1.113.0-dev \
  /nix/store/x3z0q7w8qz34xkhfzs5m3567g0f5fi50-circt-1.113.0-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398061-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/z0vvcwgnz5x4zhkyzg2wwr5rnvf7s9c9-circt-1.113.0 \
  /nix/store/p7mc3jx6afa5g3k5bgx6iibffy3i6ci3-circt-1.113.0-dev \
  /nix/store/l90gcxi6x3rfcdilr1qz0jvhg41f47pb-circt-1.113.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-398061-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/lmxv3kqagkkq3rn2p19ck0aq68a13kv5-circt-1.113.0 \
  /nix/store/8v28b63wh35gifz71wb8qi5bw2r2kda4-circt-1.113.0-dev \
  /nix/store/7pzm0rz5mc1carcvzkd2qyn7c4wp8ccn-circt-1.113.0-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib
