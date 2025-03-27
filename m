From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 22:48:37 +0000
Message-ID: <393761.c2759719759@nixpkgs.nixlore.dev>
In-Reply-To: <393761@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#issuecomment-2759719759
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393761`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14118078141

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393761-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pnimi6imy056r2m262awjd7kn52kkhgf-libretls-3.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-393761-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mq4m1fp84z1dn1v7gicik2yy0b0ymms-libretls-3.8.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393761-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jvnriyswy0ifl0mxch6nkrpp68bhid6s-libretls-3.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-393761-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/csr70bxbcflb6wvk3zgv9qj9ddajcs5m-libretls-3.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libretls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libretls

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- libretls

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- libretls
