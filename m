From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gigalixir: 1.13.1 -> 1.14.0; switch to fetching from github; modernize
Date: Wed, 25 Jun 2025 16:52:09 +0000
Message-ID: <419954.c3005474299@nixpkgs.nixlore.dev>
In-Reply-To: <419954@nixpkgs.nixlore.dev>
References: <419954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419954#issuecomment-3005474299
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419954`

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15882205577

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419954-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/7cx5bd3m14cb2qj0p17k7kmqdp2v71rj-gigalixir-1.14.0 \
  /nix/store/afl8haxyxr6383dvg6grwyccpnrvvhqa-gigalixir-1.14.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419954-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/w5vmjlnfzz38mqgcyik54hrsmi0v4g91-gigalixir-1.14.0 \
  /nix/store/kdgmz7wm37lp4i46x86xyhf8y6jhpvm5-gigalixir-1.14.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419954-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/hvc5wriah75vmzkw6n3dwz6b4ikjhc8f-gigalixir-1.14.0 \
  /nix/store/knys1rg5h0dn631nkyswic98jskyv6ix-gigalixir-1.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419954-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/mm0xm1mymlfzin08bblcnp491w78ax03-gigalixir-1.14.0 \
  /nix/store/d2kc2583ymmsrvi8si89ryyhhw29zg84-gigalixir-1.14.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- gigalixir
- gigalixir.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- gigalixir
- gigalixir.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gigalixir
- gigalixir.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gigalixir
- gigalixir.dist
