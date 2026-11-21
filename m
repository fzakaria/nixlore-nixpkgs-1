From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repro-env: 0.4.5 -> 0.4.7
Date: Sat, 21 Nov 2026 23:03:55 +0000
Message-ID: <591184.c7070618759@nixpkgs.nixlore.dev>
In-Reply-To: <591184@nixpkgs.nixlore.dev>
References: <591184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591184#issuecomment-7070618759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121230355.qZpDuZsgLlzVFbZtl1Q5L3m_AG3AgdeTKz46fRLrShs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591184`
Commit: [`3a83b1a111805bc7c6ea0b947f8501b93d1d2352`](https://github.com/NixOS/nixpkgs/commit/3a83b1a111805bc7c6ea0b947f8501b93d1d2352) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a83b1a111805bc7c6ea0b947f8501b93d1d2352..pull/591184/head))
Merge: [`619a6b4fdf5ae6847d8fd313e298c25c3c59ad1f`](https://github.com/NixOS/nixpkgs/commit/619a6b4fdf5ae6847d8fd313e298c25c3c59ad1f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44958291343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjl9rs9yh41zn09bbc4cvp4dpidf4waq-repro-env-0.4.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1h9qf68927q9cdr0s7xx04i2xfmaigq-repro-env-0.4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzh3pr81v9aha72fdi2ps6r8qg2qq8n6-repro-env-0.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- repro-env

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- repro-env

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- repro-env
