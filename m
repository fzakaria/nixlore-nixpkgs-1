From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: 2.45.0 -> 2.46.0
Date: Fri, 20 Jun 2025 09:54:40 +0000
Message-ID: <418350.c2990599052@nixpkgs.nixlore.dev>
In-Reply-To: <418350@nixpkgs.nixlore.dev>
References: <418350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418350#issuecomment-2990599052
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418350`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15776214469

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418350-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j3zv2z8rnhxidiknzdss5yp578whqsms-fastfetch-2.46.0 \
  /nix/store/awwz66i47r4dn21np9xknwy8sg8dribf-fastfetch-2.46.0-man \
  /nix/store/cs3vchwv82482vmrv7iaxaw46vdprs5s-fastfetch-2.46.0 \
  /nix/store/ljlkv5h01skyz2m2grqr6afyhq358dm0-fastfetch-2.46.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-418350-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fswkf17i5fw33cpffvhl60a0nsjr0s5w-fastfetch-2.46.0 \
  /nix/store/hwz2j9fdnf9djryw24yl8df0f2fa56sf-fastfetch-2.46.0-man \
  /nix/store/ym933nv0m8xd54prdfijybip547q6p0p-fastfetch-2.46.0 \
  /nix/store/dxhf2hm7bi4znprfzs0p61skpw1av6b0-fastfetch-2.46.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-418350-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7xsy20dfz1hwayqxkxmcipw5567hwpda-fastfetch-2.46.0 \
  /nix/store/xshhrz4hgi2il3dfj2i4wbdcp88a4i6i-fastfetch-2.46.0-man \
  /nix/store/pjz63m9w4frfh6qn84hxwka83hdsjkmj-fastfetch-2.46.0 \
  /nix/store/mg32zyn3i3kdk8i9c0bjv4q5kpgxg92i-fastfetch-2.46.0-man
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
