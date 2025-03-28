From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rembg, rembg: init at 2.0.62
Date: Fri, 28 Mar 2025 10:49:09 +0000
Message-ID: <383654.c2760958147@nixpkgs.nixlore.dev>
In-Reply-To: <383654@nixpkgs.nixlore.dev>
References: <383654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383654#issuecomment-2760958147
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 383654`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14127152517

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-383654-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6cl2casbmlby86p3qdzbj8r5qf34fmzm-python3.12-asyncer-0.0.8 \
  /nix/store/ngd1xwcpsp8s9m63qqvbfh05d5vlbsk2-python3.12-asyncer-0.0.8-dist \
  /nix/store/rdqpalq4j5076dpa91djv2fxs4g6zdv7-python3.12-rembg-2.0.65 \
  /nix/store/658cirwp3arylyhdj6kwqdm3b0mrkgqs-python3.12-rembg-2.0.65-dist \
  /nix/store/98d46y3bn5v5gsbvfl46k6rj9xsb6dmq-python3.13-asyncer-0.0.8 \
  /nix/store/ylirmvnd7nwra7jp0cbx4pfd0fjv2s33-python3.13-asyncer-0.0.8-dist \
  /nix/store/7iwh0pr9p1wyirrp3bvk78491q41kv1a-python3.13-rembg-2.0.65 \
  /nix/store/kz2in54ghzbdq6dfmrw9dva9c8r65daa-python3.13-rembg-2.0.65-dist \
  /nix/store/l1cch109gl9fjl6byl63c96yl8m2bjdj-python3.12-rembg-2.0.65 \
  /nix/store/f3qahpm0pgyni9042ngn0ma4v226pc5b-python3.12-rembg-2.0.65-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-383654-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6z5alb4rmspk5lh6f418s4zcqhp3bm1p-python3.12-asyncer-0.0.8 \
  /nix/store/01192r936j35gsj60i2z9sq7fka0k0cv-python3.12-asyncer-0.0.8-dist \
  /nix/store/ayv15gjhs1bvxymfybghfhwz1c2hx4wq-python3.13-asyncer-0.0.8 \
  /nix/store/074jzmr6wwfl95gsbhbvk5428ana17v1-python3.13-asyncer-0.0.8-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-383654-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5w68bd5npa8kvr7mpnfbw7wxc6lrsr79-python3.12-asyncer-0.0.8 \
  /nix/store/pbymbrldp8gjv4lsaxb2l043n91fd7w0-python3.12-asyncer-0.0.8-dist \
  /nix/store/d9xw9djc49k5dqipw8jg3i5ml3fws7aa-python3.13-asyncer-0.0.8 \
  /nix/store/g7yfgxq3gk0frn4bmprp72cg4dy9hq1k-python3.13-asyncer-0.0.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-383654-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2dnh2r18n8b5mbzqp9d0nfi790ij9fy5-python3.12-asyncer-0.0.8 \
  /nix/store/lq2hwa2bip1gjfsk6fgnd0ziyq9liwdg-python3.12-asyncer-0.0.8-dist \
  /nix/store/q85ipcr81m33kqd3g6hhcnj0p35y76a6-python3.13-asyncer-0.0.8 \
  /nix/store/8pywq72hnd3c11h7g0n1arf63rfkjq83-python3.13-asyncer-0.0.8-dist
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
