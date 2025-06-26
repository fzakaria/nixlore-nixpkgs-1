From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-postgres-partition: 0.1.1 -> 0.1.4
Date: Thu, 26 Jun 2025 22:29:39 +0000
Message-ID: <420073.c3010353002@nixpkgs.nixlore.dev>
In-Reply-To: <420073@nixpkgs.nixlore.dev>
References: <420073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420073#issuecomment-3010353002
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420073`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15913701481

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420073-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8cg46qa6bnn72pdq9q1q6wzb3ncvspk4-glitchtip-5.0.4 \
  /nix/store/ycwv8lpksmak8i5b36fgvzr5mfc4zlqf-python3.12-django-postgres-partition-0.1.4 \
  /nix/store/s4nl6nsi8g0nmz2vs06273cxxhbvjmbm-python3.12-django-postgres-partition-0.1.4-dist \
  /nix/store/sch94qzghk2wfxgwmk17d905aqrzywx7-python3.13-django-postgres-partition-0.1.4 \
  /nix/store/jqrg8njilqd466ddg464mvf2nxch65a0-python3.13-django-postgres-partition-0.1.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-420073-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a8vd8vbiv43zgbrbvys3x42d3hizz4x5-glitchtip-5.0.4 \
  /nix/store/w634wpaibl1myv084k3zdz4gpvaqhy6m-python3.12-django-postgres-partition-0.1.4 \
  /nix/store/r7fnygv8sg01qxp35vy1lqq0hwjc1asl-python3.12-django-postgres-partition-0.1.4-dist \
  /nix/store/3df2hlf4j6dn5wlzdaqjpm518lah7wlr-python3.13-django-postgres-partition-0.1.4 \
  /nix/store/glxz4j1sir46rgycb3my76ilcvwbyanb-python3.13-django-postgres-partition-0.1.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-420073-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9m4iif0b7wywdczm1vk6z3kq695yflqp-python3.12-django-postgres-partition-0.1.4 \
  /nix/store/fmngrlj1y7gxklz0x8w8i7ahjcnqh07q-python3.12-django-postgres-partition-0.1.4-dist \
  /nix/store/a1l590hb9hyq8dsfx442ab7dzb71n0gx-python3.13-django-postgres-partition-0.1.4 \
  /nix/store/qavbjqa65ixdi15j9a5alpxfl1q04id0-python3.13-django-postgres-partition-0.1.4-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- glitchtip
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- glitchtip
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist
