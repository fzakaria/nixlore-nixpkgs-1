From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhydrogen: init at 0-unstable-2025-04-06 (bbca575b)
Date: Fri, 11 Apr 2025 10:19:22 +0000
Message-ID: <397183.c2796489241@nixpkgs.nixlore.dev>
In-Reply-To: <397183@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183#issuecomment-2796489241
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 397183`

Logs: https://github.com/ilarvne/nixpkgs-review-gha/actions/runs/14400905111

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/nqkdcmr336hlq205wb7a4pii29vrnr4y-libhydrogen-0-unstable-2025-04-06 \
  /nix/store/3y14hw19vp4i1rzpd4v2drw55ssl7idc-libhydrogen-0-unstable-2025-04-06-dev
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-397183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/jw4ipgbs646kbpqsqisrijz6ac0pfj9m-libhydrogen-0-unstable-2025-04-06 \
  /nix/store/j1bv9yd5mv58ya8wlsigpzgvkam9mqjj-libhydrogen-0-unstable-2025-04-06-dev
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397183-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/5r09gmgyhxz2sjypvjd0ip8hf1d5rkq0-libhydrogen-0-unstable-2025-04-06 \
  /nix/store/msmmvcppf50hdrv61qikknl4rwi29wnj-libhydrogen-0-unstable-2025-04-06-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-397183-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ilarvne.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ilarvne.cachix.org-1:wgJB0Qc+6NHOsBj5r9HinhjrjH1TOIvGapUvCiej0L0=
  ' \
  /nix/store/rni6j47fb316pcsrgl1cbxx1rrmbkiwd-libhydrogen-0-unstable-2025-04-06 \
  /nix/store/0dcj7207qij3yjv7g7c8ry8x9pf550kn-libhydrogen-0-unstable-2025-04-06-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libhydrogen
- libhydrogen.dev

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libhydrogen
- libhydrogen.dev

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- libhydrogen
- libhydrogen.dev

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- libhydrogen
- libhydrogen.dev
