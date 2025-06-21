From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: init at 0-unstable-2025-06-23
Date: Sat, 21 Jun 2025 19:16:50 +0000
Message-ID: <418817.c2993731092@nixpkgs.nixlore.dev>
In-Reply-To: <418817@nixpkgs.nixlore.dev>
References: <418817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418817#issuecomment-2993731092
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418817`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15798800985

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2jina8l688h4gbwamq985sacnifc8qrd-bruijn-0-unstable-2025-04-18 \
  /nix/store/lf0lplffa69qqy9rcgnj01r6kb2vnkmh-bruijn-0-unstable-2025-04-18-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418817-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/96bps936frzf0nbany03l1bdbd0bmdn7-bruijn-0-unstable-2025-04-18 \
  /nix/store/zw6x72s2hbd3rwwa7n41mdbci1m6isv3-bruijn-0-unstable-2025-04-18-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418817-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c7vahdh2b3wv1sykikf4kd08f3q7xk9n-bruijn-0-unstable-2025-04-18 \
  /nix/store/w9yz29in6yx257c5qaghr53mqkx99h6l-bruijn-0-unstable-2025-04-18-data
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data
