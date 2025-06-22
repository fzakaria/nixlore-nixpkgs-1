From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlist: init at 4.0.1
Date: Sun, 22 Jun 2025 16:20:29 +0000
Message-ID: <418683.c2994300958@nixpkgs.nixlore.dev>
In-Reply-To: <418683@nixpkgs.nixlore.dev>
References: <418683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418683#issuecomment-2994300958
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418683`

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15808418808

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418683-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/g10mzlw12jr4ypgxfzfjcmyz22zi2dlb-openlist-4.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418683-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/prlhq9sk9ncdzmgbzswgfpda1rrsbnqg-openlist-4.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418683-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/n0pl73p77y9nyr1zp330j6j9ihaxbb1a-openlist-4.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418683-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/f2admiqfa4l9drsd7r5dy2jnj9fb3kn1-openlist-4.0.1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- openlist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- openlist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openlist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openlist
