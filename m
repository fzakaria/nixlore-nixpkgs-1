From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tt-perf-report: 1.2.4 -> 1.6.0
Date: Fri, 30 Oct 2026 22:30:13 +0000
Message-ID: <540567.c6534862674@nixpkgs.nixlore.dev>
In-Reply-To: <540567@nixpkgs.nixlore.dev>
References: <540567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540567#issuecomment-6534862674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030223013.4PhV2YPYE7mUW8057D2KSb4COmia-mNddDFKA0kpe14@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 540567`
Commit: [`71a6aee93bf32d6fccabbd2a0a28111bd6729aaa`](https://github.com/NixOS/nixpkgs/commit/71a6aee93bf32d6fccabbd2a0a28111bd6729aaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71a6aee93bf32d6fccabbd2a0a28111bd6729aaa..pull/540567/head))
Merge: [`845ddbec89d9e5223a025914134be8fa68385cb5`](https://github.com/NixOS/nixpkgs/commit/845ddbec89d9e5223a025914134be8fa68385cb5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41138100081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgcv0cdjcwbs1w520r096px0zklpwydk-python3.13-tt-perf-report-1.5.0 \
  /nix/store/gx7rya4qibjn7p1r6x3s3fh7lksjdf69-python3.14-tt-perf-report-1.5.0-dist \
  /nix/store/lymllwq3f2y9vmm1r5vjrm4f4wz1v6j4-python3.14-tt-perf-report-1.5.0 \
  /nix/store/bdks0jb25jzf4d96dzr0sx97923kzmk6-python3.13-tt-perf-report-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw2bj6n45zai74hmp8fl9ckj0fcskhyx-python3.14-tt-perf-report-1.5.0-dist \
  /nix/store/lkifvzynvzj9n35gwlzrm50wlvwq4ra0-python3.13-tt-perf-report-1.5.0 \
  /nix/store/2dfh83w1b74syclyigf67zwgazxmxvym-python3.13-tt-perf-report-1.5.0-dist \
  /nix/store/a5b5ys94rlqh6r26p3liwglwjgs3r739-python3.14-tt-perf-report-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3ndvy9h082bycw9mwls6mf02igsbwgr-python3.14-tt-perf-report-1.5.0-dist \
  /nix/store/0wjmril3qxsr572c7i2rs7x7d54g74xf-python3.14-tt-perf-report-1.5.0 \
  /nix/store/ycxvs2gxcsqqh5wfqqhgsvfcim51iab6-python3.13-tt-perf-report-1.5.0-dist \
  /nix/store/k8hkapw1rlj2hxv14xlh45qkczn9c2ff-python3.13-tt-perf-report-1.5.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 2 packages built:

- python314Packages.tt-perf-report
- python313Packages.tt-perf-report

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 2 packages built:

- python313Packages.tt-perf-report
- python314Packages.tt-perf-report

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tt-perf-report
- python314Packages.tt-perf-report
