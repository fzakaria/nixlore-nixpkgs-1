From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cloud: 2.20.0 -> 2.21.0
Date: Sat, 21 Nov 2026 22:54:28 +0000
Message-ID: <591185.c7070509852@nixpkgs.nixlore.dev>
In-Reply-To: <591185@nixpkgs.nixlore.dev>
References: <591185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591185#issuecomment-7070509852
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121225428.vR0Hd0K2sfQVrYWkoaQ7GAd9Fj0-1M8c2ntWf1kmGU0@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591185`
Commit: [`576eb0d4533e5fd3bdd77af61999e99392e64fc2`](https://github.com/NixOS/nixpkgs/commit/576eb0d4533e5fd3bdd77af61999e99392e64fc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/576eb0d4533e5fd3bdd77af61999e99392e64fc2..pull/591185/head))
Merge: [`ea5d001fd32e9a1f2b7030a59ffff111ba38999d`](https://github.com/NixOS/nixpkgs/commit/ea5d001fd32e9a1f2b7030a59ffff111ba38999d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44958065135/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fn714n844r57g5m03gvs17ba7s15hi0-python3.14-llama-cloud-2.20.0 \
  /nix/store/wa2q9cqfh8s0nqlwcymc0zg9xch0yrj9-python3.14-llama-cloud-2.20.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nm7735if4jvp9c8cyaqh06a7kwrjgf30-python3.14-llama-cloud-2.20.0-dist \
  /nix/store/lw3dbknlgg57scps1kyxr732ks4szvbs-python3.14-llama-cloud-2.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gp9l6ac91ajfafv7pp88zq34fkm0nzvw-python3.14-llama-cloud-2.20.0-dist \
  /nix/store/llhdglkqkhy257ip29akxxaf2ma70ff4-python3.14-llama-cloud-2.20.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.llama-cloud

  :white_check_mark: 1 package built:

- python314Packages.llama-cloud

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.llama-cloud

  :white_check_mark: 1 package built:

- python314Packages.llama-cloud

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.llama-cloud

  :white_check_mark: 1 package built:

- python314Packages.llama-cloud
