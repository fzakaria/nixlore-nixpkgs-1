From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tigervnc: 1.14.0 -> 1.15.0, also use `tag` / `hash` / `finalAttrs`
Date: Fri, 23 May 2025 14:50:43 +0000
Message-ID: <409035.c2904695919@nixpkgs.nixlore.dev>
In-Reply-To: <409035@nixpkgs.nixlore.dev>
References: <409035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409035#issuecomment-2904695919
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409035`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15213025612

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409035-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8vjg7h6rbjn7ybgqp2rcbxb0m5sf3nf9-crowbar-unstable-2020-04-23 \
  /nix/store/9xzyxhxm2ycqmsljrzic6kvqk28vqq94-crowbar-unstable-2020-04-23-dist \
  /nix/store/slsi48im6lmv1zpj47dcrmnv4gj44f7g-nemu-3.3.1 \
  /nix/store/csv57cvvqk41rh9yhircd7sxzbpip6d0-tigervnc-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409035-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z690vmqprc1xkqi9yv8fn6aigbs911w5-crowbar-unstable-2020-04-23 \
  /nix/store/6fwcaa5knqmjic4dgp5w0xggpyxrk4p6-crowbar-unstable-2020-04-23-dist \
  /nix/store/4jmd7xnqj3sz9spg0hs0migllcnj9nfk-nemu-3.3.1 \
  /nix/store/5j6g27kg8bglc54wzrfx58kjp4j8p6ak-tigervnc-1.15.0
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- crowbar
- crowbar.dist
- nemu
- tigervnc

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- crowbar
- crowbar.dist
- nemu
- tigervnc

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 3 packages marked as broken and skipped:

- crowbar
- crowbar.dist
- tigervnc

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 3 packages marked as broken and skipped:

- crowbar
- crowbar.dist
- tigervnc
