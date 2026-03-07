From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_0.9.1_=E2=86=92_1.4.0?=
Date: Sat, 07 Mar 2026 13:44:40 +0000
Message-ID: <267315.c4016549746@nixpkgs.nixlore.dev>
In-Reply-To: <267315@nixpkgs.nixlore.dev>
References: <267315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267315#issuecomment-4016549746
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 267315`
Commit: [`ba62e6b273c1c0b1dafd2f9c10ab3ac2ee69d202`](https://github.com/NixOS/nixpkgs/commit/ba62e6b273c1c0b1dafd2f9c10ab3ac2ee69d202) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba62e6b273c1c0b1dafd2f9c10ab3ac2ee69d202..pull/267315/head))
Merge: [`4dbbbcc15166af628db927931cef7a9cb9517103`](https://github.com/NixOS/nixpkgs/commit/4dbbbcc15166af628db927931cef7a9cb9517103)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/22799707536

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-267315-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/fqlnimhvpi2zd99cg2y2c8yqjhqbrmw9-martin-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-267315-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/k6sgbgcwzbfd9c7x4g0c1ka6hifhwf2m-martin-1.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-267315-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/migjb43c3pb3iskz5ag9gw05l4vhq8ry-martin-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-267315-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/l8bpym3rw53ib1l3dnbfazimqw17yhq8-martin-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- martin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- martin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- martin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- martin
