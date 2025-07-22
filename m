From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: 0.13.9 -> 0.13.10
Date: Tue, 22 Jul 2025 05:19:22 +0000
Message-ID: <420322.c3101072715@nixpkgs.nixlore.dev>
In-Reply-To: <420322@nixpkgs.nixlore.dev>
References: <420322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420322#issuecomment-3101072715
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420322`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16435301658

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420322-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/h9r94b9p7r5y6m5y24c6b7da2bwzi2p6-k3sup-0.13.10 \
  /nix/store/3hqx3k4wjxx6qkmvx0669n8bm33qnf8w-nuv-3.0.1-beta.2405292059
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420322-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/cfvvpchj8v02sb9skaj4qpj5rb9gfq8j-k3sup-0.13.10 \
  /nix/store/b4ximaj7vp0gwsccwabzy24c853c8b29-nuv-3.0.1-beta.2405292059
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420322-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/wwvr28mdvwk97dkzx1rj6hgxhqf8rd6x-k3sup-0.13.10 \
  /nix/store/icd9d9wlps4508cp395w9dvqif0rqrrd-nuv-3.0.1-beta.2405292059
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420322-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/1wknrl4b9f8pkvyilgvp8b1ii2ay9p9s-k3sup-0.13.10 \
  /nix/store/yfs15x7jn5wvj82gmzsm39lnhqllicla-nuv-3.0.1-beta.2405292059
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- k3sup
- nuv

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- k3sup
- nuv

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- k3sup
- nuv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- k3sup
- nuv
