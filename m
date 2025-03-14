From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.rtslib: 2.2.0 -> 2.2.2
Date: Fri, 14 Mar 2025 18:33:09 +0000
Message-ID: <389871.c2725469759@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871#issuecomment-2725469759
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 389871`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13863041888

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389871-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lfkspdvcl8z3n6h8pf9hjhnn3ibgk2ps-python3.12-rtslib-2.2.2 \
  /nix/store/2pzyn4srqfccnnngddy79bbgfmkzf9wi-python3.12-rtslib-2.2.2-dist \
  /nix/store/b0488m51xvvhl87yzy495pnqvxl24v48-python3.13-rtslib-2.2.2 \
  /nix/store/3nn259s6igv6zgzg08fgnnyc6hhy5r6q-python3.13-rtslib-2.2.2-dist \
  /nix/store/wfs3izrwhh23wdq8v7d72y42wp7zw66v-targetcli-2.1.58 \
  /nix/store/b7j4a06gaffp5gmygh32qh497j0r6k7d-targetcli-2.1.58-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-389871-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gacxc9jh4r8kf8h00mbhmsnr8j103rdd-python3.12-rtslib-2.2.2 \
  /nix/store/dal4kph93lasbyb7hpmgnx0lzxd83sck-python3.12-rtslib-2.2.2-dist \
  /nix/store/zgza5vcgl45xf8h4ymmhgy9piybj6wys-python3.13-rtslib-2.2.2 \
  /nix/store/51gdgdr6rmp1byqv2n3r5hsjy7ls5dxp-python3.13-rtslib-2.2.2-dist \
  /nix/store/s15mjmi3dxzfk7mjgnps0y78psbakxpb-targetcli-2.1.58 \
  /nix/store/iwhkppjv15zvc9yj1fxa841by76pd52l-targetcli-2.1.58-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.rtslib
- python312Packages.rtslib.dist
- python313Packages.rtslib
- python313Packages.rtslib.dist
- targetcli
- targetcli.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.rtslib
- python312Packages.rtslib.dist
- python313Packages.rtslib
- python313Packages.rtslib.dist
- targetcli
- targetcli.dist
