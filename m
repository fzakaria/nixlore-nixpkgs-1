From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libweaver: 0-unstable-2026-07-25 -> 0-unstable-2026-12-10
Date: Fri, 23 Oct 2026 02:36:22 +0000
Message-ID: <559334.c6356031591@nixpkgs.nixlore.dev>
In-Reply-To: <559334@nixpkgs.nixlore.dev>
References: <559334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559334#issuecomment-6356031591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023023622.ovrFamKVhfLF7PIrGwPqIWUr330vfz5AsaKLFgMG2bg@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559334`
Commit: [`7a47b44afddfd4f748e1e8b5107e4b3a2ac69a46`](https://github.com/NixOS/nixpkgs/commit/7a47b44afddfd4f748e1e8b5107e4b3a2ac69a46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a47b44afddfd4f748e1e8b5107e4b3a2ac69a46..pull/559334/head))
Merge: [`7c0c23874a58528a802a06e99de2fd72e9c95f78`](https://github.com/NixOS/nixpkgs/commit/7c0c23874a58528a802a06e99de2fd72e9c95f78)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39889788744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n8kzawwvhdjhyyh88b7jl4wbnx9rm72-libweaver-0-unstable-2026-08-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0cq5w13zz0k4qpb3d2rvpybys33l0yf-libweaver-0-unstable-2026-08-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jwd28gihk3c15qaw7r56rny304z4c9v-libweaver-0-unstable-2026-08-21
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- isle-portable

  :white_check_mark: 1 package built:

- libweaver

---
### `aarch64-linux`

  :x: 1 package failed to build:

- isle-portable

  :white_check_mark: 1 package built:

- libweaver

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- isle-portable

  :white_check_mark: 1 package built:

- libweaver
