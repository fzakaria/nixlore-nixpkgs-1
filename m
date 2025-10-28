From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Tue, 28 Oct 2025 23:29:58 +0000
Message-ID: <401730.c3458970348@nixpkgs.nixlore.dev>
In-Reply-To: <401730@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#issuecomment-3458970348
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401730`
Commit: [`e872a6d8ab1b3080054440e81545e91debef9b70`](https://github.com/NixOS/nixpkgs/commit/e872a6d8ab1b3080054440e81545e91debef9b70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e872a6d8ab1b3080054440e81545e91debef9b70..pull/401730/head))
Merge: [`9c9ffb06afaafa83f50286ad27aa4d7528480147`](https://github.com/NixOS/nixpkgs/commit/9c9ffb06afaafa83f50286ad27aa4d7528480147)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/18891996617

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401730-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/rcsdf0wd03k3kjf5d6ggrkl85p3mbcss-python3.12-rospkg-1.6.0 \
  /nix/store/y1d0rpncb2jfmsk41vl7w70gmiq0yp7p-python3.12-rospkg-1.6.0-dist \
  /nix/store/3792bj843pgn63rlgzqkc6hn889rw26d-python3.13-rospkg-1.6.0 \
  /nix/store/n9jkdfnzagr9ir94myw23imcywgxnw75-python3.13-rospkg-1.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-401730-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/32mm072bwqghmqhw0vz4wwvmg1plhjgg-python3.12-rospkg-1.6.0 \
  /nix/store/dxlpcy1n9b752r5x1a8nskyspw5rbrh5-python3.12-rospkg-1.6.0-dist \
  /nix/store/pzazj904z0i3dbarar7pjl21w4ralyj4-python3.13-rospkg-1.6.0 \
  /nix/store/0x88pihd75lhwrfszwv5bpkc2diyqjj4-python3.13-rospkg-1.6.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401730-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/zkh82paz2cm8q65f566sqvw37is60ad5-python3.12-rospkg-1.6.0 \
  /nix/store/5b22329cbg41r4yaq4w4vbhkk5zddzhx-python3.12-rospkg-1.6.0-dist \
  /nix/store/0g34msywz3qn98c220rvqgnffjqinbhh-python3.13-rospkg-1.6.0 \
  /nix/store/s9bna1bg7dh6n0wy1frcl6v2x0xb46mr-python3.13-rospkg-1.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-401730-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/wm80gj8g7jvvwygav1fkvsysqkxqra2l-python3.12-rospkg-1.6.0 \
  /nix/store/a6rswcwbq2mmd92l3j5r3rjhda3rdjzy-python3.12-rospkg-1.6.0-dist \
  /nix/store/cp4shbabfjgb1wv2bsbkkyrbsd0j6i9g-python3.13-rospkg-1.6.0 \
  /nix/store/nllv4jvclbdzr1hx3s8b81x1f7gc89zf-python3.13-rospkg-1.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rospkg
- python312Packages.rospkg.dist
- rosversion (python313Packages.rospkg)
- rosversion.dist (python313Packages.rospkg.dist)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.rospkg
- python312Packages.rospkg.dist
- rosversion (python313Packages.rospkg)
- rosversion.dist (python313Packages.rospkg.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.rospkg
- python312Packages.rospkg.dist
- rosversion (python313Packages.rospkg)
- rosversion.dist (python313Packages.rospkg.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.rospkg
- python312Packages.rospkg.dist
- rosversion (python313Packages.rospkg)
- rosversion.dist (python313Packages.rospkg.dist)
