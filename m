From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-test-result: init at 0.3.8
Date: Tue, 28 Oct 2025 23:57:45 +0000
Message-ID: <411078.c3459051592@nixpkgs.nixlore.dev>
In-Reply-To: <411078@nixpkgs.nixlore.dev>
References: <411078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411078#issuecomment-3459051592
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411078`
Commit: [`27ddffe47d5b6adc4f1f73d452556cfc13f6f3f5`](https://github.com/NixOS/nixpkgs/commit/27ddffe47d5b6adc4f1f73d452556cfc13f6f3f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27ddffe47d5b6adc4f1f73d452556cfc13f6f3f5..pull/411078/head))
Merge: [`85e096291af40e3b3ca426b6aafcaccf56f6dad0`](https://github.com/NixOS/nixpkgs/commit/85e096291af40e3b3ca426b6aafcaccf56f6dad0)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/18892491624

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411078-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/qh7i7p83bdbgm4hq3qrlqyq2qjgzb4s5-python3.12-colcon-test-result-0.3.8 \
  /nix/store/xvinilc7rabnfjmpi3j9djacilm59sji-python3.12-colcon-test-result-0.3.8-dist \
  /nix/store/1p6xfrgkr7kzlcz8wgh1cficcnyv1dxd-python3.13-colcon-test-result-0.3.8 \
  /nix/store/a1dj4xnqbh8kz2hswaddnn6lp1xn00k3-python3.13-colcon-test-result-0.3.8-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411078-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/6pwdgb1jczwrd92a871nna8l8lb2k3rr-python3.12-colcon-test-result-0.3.8 \
  /nix/store/qy0wj9950b04dxnfig5567fpv96lnqya-python3.12-colcon-test-result-0.3.8-dist \
  /nix/store/vxmnnyhdxiafmx4q9dmjd8fpvdqj61l6-python3.13-colcon-test-result-0.3.8 \
  /nix/store/f0f77v8h41xkng1x1qg90f629slplj1g-python3.13-colcon-test-result-0.3.8-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411078-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/jqy67ccj2wi24d5n8k0mg30aa3fb7rmb-python3.12-colcon-test-result-0.3.8 \
  /nix/store/x6k9yzpzw93pbpmiyny8pwqi3wfvg053-python3.12-colcon-test-result-0.3.8-dist \
  /nix/store/fvlfwr0yxz1jyg5k1920b4rfsjs0zhc6-python3.13-colcon-test-result-0.3.8 \
  /nix/store/c9f41mmylq8qh8rdp56mg7cmx88aizd3-python3.13-colcon-test-result-0.3.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411078-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/chfgq1zmg8nr65b85s6lnd5ij1h3avl9-python3.12-colcon-test-result-0.3.8 \
  /nix/store/1j0kx6qlm0vmhkgilbv0xzw1f3q1gbs6-python3.12-colcon-test-result-0.3.8-dist \
  /nix/store/l3phj3krb3za4v42hcp4kfwcrqjiwg9w-python3.13-colcon-test-result-0.3.8 \
  /nix/store/6474b2wdf4zh37i4rylw8f3sxgfg17a4-python3.13-colcon-test-result-0.3.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-test-result
- python312Packages.colcon-test-result.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-test-result
- python312Packages.colcon-test-result.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-test-result
- python312Packages.colcon-test-result.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-test-result
- python312Packages.colcon-test-result.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
