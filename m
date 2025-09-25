From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Thu, 25 Sep 2025 05:26:54 +0000
Message-ID: <411007.c3332200819@nixpkgs.nixlore.dev>
In-Reply-To: <411007@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#issuecomment-3332200819
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411007`
Commit: [`c156dd0dab641c6903bed9afa39d0f86cc653236`](https://github.com/NixOS/nixpkgs/commit/c156dd0dab641c6903bed9afa39d0f86cc653236) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c156dd0dab641c6903bed9afa39d0f86cc653236..pull/411007/head))
Merge: [`d2cc35dba64617cab1203b6f700039b00badea1a`](https://github.com/NixOS/nixpkgs/commit/d2cc35dba64617cab1203b6f700039b00badea1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17997586876

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4gj3304bly5c27cb51cr8ay6nljgmyq-dness-0.5.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ac06bc0i5y6ixj3k6pbxdxp5609h3g8-dness-0.5.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411007-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kd74jcr6nm6zp29h6zjbwchiqb0mam01-dness-0.5.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411007-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29kdcvsvhg3s7kg03hvlkmhd8d7f6q3d-dness-0.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dness

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dness

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dness

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dness
