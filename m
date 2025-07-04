From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.06.27 -> 2025.07.04
Date: Fri, 04 Jul 2025 23:40:00 +0000
Message-ID: <422553.c3037416577@nixpkgs.nixlore.dev>
In-Reply-To: <422553@nixpkgs.nixlore.dev>
References: <422553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422553#issuecomment-3037416577
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422553`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16082174039

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-422553-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r54f9ib19mxq44bivnsym5s8bsisyh1b-ytdl-sub-2025.07.04 \
  /nix/store/z05mck16wddzw82apmj46y3048sn4y6z-ytdl-sub-2025.07.04-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-422553-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/05yf725diq9n830rj2ki8p3jcdpcb1lm-ytdl-sub-2025.07.04 \
  /nix/store/fc2zh6w1h4jcrqm8za6di8lap182pakk-ytdl-sub-2025.07.04-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-422553-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q42dmhg42sfkyyxwgky0pk9d5bmi9chj-ytdl-sub-2025.07.04 \
  /nix/store/5i1sxxmk9c81vq8m3x4g8wwp4yxp20p4-ytdl-sub-2025.07.04-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
