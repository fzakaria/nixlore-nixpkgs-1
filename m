From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.aria2p: enable tui by default; mark broken on darwin
Date: Wed, 25 Jun 2025 17:37:25 +0000
Message-ID: <419979.c3005622350@nixpkgs.nixlore.dev>
In-Reply-To: <419979@nixpkgs.nixlore.dev>
References: <419979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419979#issuecomment-3005622350
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419979`

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15883115727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419979-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/rhckkcbajlzawdxab9wrrw14sr3qj2aq-python3.12-aria2p-0.12.1 \
  /nix/store/svv490rmzw1arr38ba4vah7zps3hy807-python3.12-aria2p-0.12.1-dist \
  /nix/store/rb6c8mdqbrjxx2j9g3y5id3iz6fpa4k5-python3.13-aria2p-0.12.1 \
  /nix/store/2kqgrw5d5cxs6b4k56ipx9nq39xd0ss1-python3.13-aria2p-0.12.1-dist \
  /nix/store/zc7l3ldp7zhl191rp3kpfq0jzvsx4lz5-varia-2025.5.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419979-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/clyyplj9y8imriskmwcj4r574wfgz3gm-python3.12-aria2p-0.12.1 \
  /nix/store/civsf9my8md9rq226331wmwixrg2ck83-python3.12-aria2p-0.12.1-dist \
  /nix/store/abn9apz09d9qih4h9ihbraw4ba3w5lx1-python3.13-aria2p-0.12.1 \
  /nix/store/0adbpax80ca8l3sdhiwzi0yp12rr76kk-python3.13-aria2p-0.12.1-dist \
  /nix/store/2a45saq5i649klqp1sawibwpdsvmv08h-varia-2025.5.14
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- python312Packages.aria2p
- python312Packages.aria2p.dist
- python313Packages.aria2p
- python313Packages.aria2p.dist
- varia

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- python312Packages.aria2p
- python312Packages.aria2p.dist
- python313Packages.aria2p
- python313Packages.aria2p.dist
- varia
