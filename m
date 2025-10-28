From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-package-selection: init at 0.2.10
Date: Tue, 28 Oct 2025 23:47:13 +0000
Message-ID: <411183.c3459028248@nixpkgs.nixlore.dev>
In-Reply-To: <411183@nixpkgs.nixlore.dev>
References: <411183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411183#issuecomment-3459028248
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411183`
Commit: [`d6ae12ca77a77104c8e83e4ce3335bbdee0b4ac9`](https://github.com/NixOS/nixpkgs/commit/d6ae12ca77a77104c8e83e4ce3335bbdee0b4ac9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6ae12ca77a77104c8e83e4ce3335bbdee0b4ac9..pull/411183/head))
Merge: [`3f28256ee0f4efd531f7a7ba4cf3055a7a6d17ea`](https://github.com/NixOS/nixpkgs/commit/3f28256ee0f4efd531f7a7ba4cf3055a7a6d17ea)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/18892334671

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/xjryimlsfqg9v6cf1vvyf0d9pdc6qywi-python3.12-colcon-package-selection-0.2.10 \
  /nix/store/aj3bg2n87nd5s45wnnhmzqdqcfkrimwj-python3.12-colcon-package-selection-0.2.10-dist \
  /nix/store/hsgr1as7gy8ivqza06wj4a2d97q2ziws-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/p4qznz4imj4662z7qm981x83dl2fpa34-python3.13-colcon-package-selection-0.2.10-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/rbk4jpmjxj7sw84icil5ncjgg1d8lla1-python3.12-colcon-package-selection-0.2.10 \
  /nix/store/xij2h28n61m9kv7jx1k8n3rnmzdncshw-python3.12-colcon-package-selection-0.2.10-dist \
  /nix/store/ky8z2fd3vdllyxc802hzi6m4fypv18gh-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/s5zypp9492b4gmgm6wcc89sfbwmhznz9-python3.13-colcon-package-selection-0.2.10-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411183-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/5mzfb850095r7fas1vg2dxgfxh8n4548-python3.12-colcon-package-selection-0.2.10 \
  /nix/store/4vfihdmkgm2z1w3rcq9wrv117i6kwis8-python3.12-colcon-package-selection-0.2.10-dist \
  /nix/store/b6f6mq3d78af39p0d6k5dnqfdya7b4y9-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/fic3psvm76z9irfcxqmp6dk86q3lf5dh-python3.13-colcon-package-selection-0.2.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411183-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/bibrv6n3x7ya8vp45030aw326jswki2k-python3.12-colcon-package-selection-0.2.10 \
  /nix/store/bx82jbr4zr6p1g05g9gpbg2xh8xn9lpp-python3.12-colcon-package-selection-0.2.10-dist \
  /nix/store/7qqk9cxc7npm5hz4bywrsxwjqa6dd1bx-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/hz059j84ivr32br7k73gdksk01v75y4p-python3.13-colcon-package-selection-0.2.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-package-selection
- python312Packages.colcon-package-selection.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-package-selection
- python312Packages.colcon-package-selection.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-package-selection
- python312Packages.colcon-package-selection.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-package-selection
- python312Packages.colcon-package-selection.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
