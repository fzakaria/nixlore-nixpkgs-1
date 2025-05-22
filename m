From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 22 May 2025 18:35:53 +0000
Message-ID: <409813.c2902208463@nixpkgs.nixlore.dev>
In-Reply-To: <409813@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#issuecomment-2902208463
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409813`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15193346760

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409813-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dr44gxp28cbr0zv2hzkds2icw91pv7zb-glitchtip-5.0.1 \
  /nix/store/pk0591x9f91h8dgz8aq8mld02x3pbwqi-python3.12-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/hjwn04v4lyl2vz3njvi9wgn5i5ixvdvn-python3.12-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/ld7avrs2wax034fkw384ga7b51na2lvj-python3.12-django-postgres-partition-0.1.1 \
  /nix/store/5n8is7r0xiqjxl1xjz89wc00p3g3hcij-python3.12-django-postgres-partition-0.1.1-dist \
  /nix/store/w598wis4337wpqa6xrh04jc1wnl94asr-python3.13-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/jvdlnzdnwrk36rrfw7zwyhn2yysi6pj1-python3.13-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/swp1ajx4hlj51schcrb4rf5qshdl376r-python3.13-django-postgres-partition-0.1.1 \
  /nix/store/j1jq1jhs1xx8ii3nfz7l3szbxki2ymh4-python3.13-django-postgres-partition-0.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-409813-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhv8nvvj2h6wmv8fqgab05hp3pcni1wa-glitchtip-5.0.1 \
  /nix/store/lpir93jkj94r8rmxn775c9jgxj88cask-python3.12-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/jhg2n7zmvxi4dlkv740q95c3rr94ipp0-python3.12-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/jfqi6j75wk8g2qw0n0ibj803vz3r86k8-python3.12-django-postgres-partition-0.1.1 \
  /nix/store/86dk6bjlknkdd3dfkdccq287785s9v5w-python3.12-django-postgres-partition-0.1.1-dist \
  /nix/store/d05wy38nbahc1gc93ih0ipvax3f5cr0p-python3.13-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/m22rpb9fxfy835hg2cm7ma8vbkzs7mm6-python3.13-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/756y1iv60wb2h7wphd3v8yfj7d94sqal-python3.13-django-postgres-partition-0.1.1 \
  /nix/store/z3zp997jwlj51l2pw195sqjacn0vhdxp-python3.13-django-postgres-partition-0.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409813-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hb78f415199ily2gcwary2wh038psq9x-python3.12-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/cack5qrckd4bhmhc0pvrm8p2qwcl1m6n-python3.12-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/m7kqay7fslbvldnj4iiy7xw6370xvc91-python3.12-django-postgres-partition-0.1.1 \
  /nix/store/qk9s2ck64r9ji9axdlg085zn8vvsvcd9-python3.12-django-postgres-partition-0.1.1-dist \
  /nix/store/vk76x9frnayndphyz93609acrhxiahj2-python3.13-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/a2xsq1f2yhfzh0qm8wdnjj9xh6958s9r-python3.13-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/jsdlm504ic7m6hdzpdyhbiyy5fad1csg-python3.13-django-postgres-partition-0.1.1 \
  /nix/store/imqbb9glwy04hs313i7iwi27wn9l90ng-python3.13-django-postgres-partition-0.1.1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 9 packages built:

- glitchtip
- python312Packages.django-ninja-cursor-pagination
- python312Packages.django-ninja-cursor-pagination.dist
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-ninja-cursor-pagination.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 9 packages built:

- glitchtip
- python312Packages.django-ninja-cursor-pagination
- python312Packages.django-ninja-cursor-pagination.dist
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-ninja-cursor-pagination.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- glitchtip

  :white_check_mark: 8 packages built:

- python312Packages.django-ninja-cursor-pagination
- python312Packages.django-ninja-cursor-pagination.dist
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-ninja-cursor-pagination.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- glitchtip

  :white_check_mark: 8 packages built:

- python312Packages.django-ninja-cursor-pagination
- python312Packages.django-ninja-cursor-pagination.dist
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-ninja-cursor-pagination.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist
