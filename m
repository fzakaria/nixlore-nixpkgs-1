From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 11.11.0 -> 11.15.0
Date: Fri, 30 Oct 2026 07:36:44 +0000
Message-ID: <580064.c6517496124@nixpkgs.nixlore.dev>
In-Reply-To: <580064@nixpkgs.nixlore.dev>
References: <580064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580064#issuecomment-6517496124
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030073644.RTlZrRYMzE4rNnSbImKP9cTJUMP1ynBMRpaFQ-OVIDk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580064`
Commit: [`efc706703b46017b00d74642d01ba5bcbeef9106`](https://github.com/NixOS/nixpkgs/commit/efc706703b46017b00d74642d01ba5bcbeef9106) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efc706703b46017b00d74642d01ba5bcbeef9106..pull/580064/head))
Merge: [`894a33d6deda52966e1ca1ac4b55a232f443dddc`](https://github.com/NixOS/nixpkgs/commit/894a33d6deda52966e1ca1ac4b55a232f443dddc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41020191960/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz4i5akw0650cnixhivy82cbaqd42bjv-heroku-11.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cs7snx32vmsjkqnpvwd5fcdpm834rqsz-heroku-11.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97764hbjnb0fd1ny67r8dxx4mzlbw5kl-heroku-11.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- heroku

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- heroku

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- heroku
