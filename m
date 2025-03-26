From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rembg, rembg: init at 2.0.62
Date: Wed, 26 Mar 2025 18:30:04 +0000
Message-ID: <383654.c2755405654@nixpkgs.nixlore.dev>
In-Reply-To: <383654@nixpkgs.nixlore.dev>
References: <383654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383654#issuecomment-2755405654
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 383654`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14089311602

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-383654-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/03ixa5higii06p3169qq2a10k5fll3vj-python3.12-asyncer-0.0.8 \
  /nix/store/rvknhr88v86ckypj3iqf8hm0zsm3kzcg-python3.12-asyncer-0.0.8-dist \
  /nix/store/rdqpalq4j5076dpa91djv2fxs4g6zdv7-python3.12-rembg-2.0.65 \
  /nix/store/658cirwp3arylyhdj6kwqdm3b0mrkgqs-python3.12-rembg-2.0.65-dist \
  /nix/store/mfm88v2a3w3va7dnl8iwc0qhjmahb01h-python3.13-asyncer-0.0.8 \
  /nix/store/6jclvzbqkm4ib7qqnd5yyhcvbvk68ssj-python3.13-asyncer-0.0.8-dist \
  /nix/store/7iwh0pr9p1wyirrp3bvk78491q41kv1a-python3.13-rembg-2.0.65 \
  /nix/store/kz2in54ghzbdq6dfmrw9dva9c8r65daa-python3.13-rembg-2.0.65-dist \
  /nix/store/n7vvy249j4ixkng85nhib755c1kz1dyp-python3.12-rembg-2.0.65 \
  /nix/store/4djf8p7q3bfhhl4vr1nzcr8f2rwzvclr-python3.12-rembg-2.0.65-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-383654-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n8j3kkbqnb4qqkniyjl8swg3xwdfx8gd-python3.12-asyncer-0.0.8 \
  /nix/store/svqywvcsg01fdjr1jinpp7aqrwbq604l-python3.12-asyncer-0.0.8-dist \
  /nix/store/mgq7vf93zcgsvxv49v4psnj7ngmwy865-python3.13-asyncer-0.0.8 \
  /nix/store/4y5xppgwijfvkxn0bj3fxmf8wj70r456-python3.13-asyncer-0.0.8-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-383654-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rjzx1pbdqm13jn8cnjprwjhvjsjsmhmf-python3.12-asyncer-0.0.8 \
  /nix/store/abrfh16y485n5yg4202wrwfkvm81wy0d-python3.12-asyncer-0.0.8-dist \
  /nix/store/ycylpqm8hi64bsjnxf7dmjaxmp58pn7x-python3.13-asyncer-0.0.8 \
  /nix/store/d5glqji6w2qsnqwbmsympyy9zlv8nrfd-python3.13-asyncer-0.0.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-383654-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3zdg45z58ppsy1vkp0llwxi5bxyyx5k9-python3.12-asyncer-0.0.8 \
  /nix/store/jqdj0iqb1yjqdhv83h70lg1w4hv9hq14-python3.12-asyncer-0.0.8-dist \
  /nix/store/lx1pf007h1byjvbpgl46xg84g79vaxig-python3.13-asyncer-0.0.8 \
  /nix/store/m80dvn5iabfs6gqchzwycrgx6xbalgba-python3.13-asyncer-0.0.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist
