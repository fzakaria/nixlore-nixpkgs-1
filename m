From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-diff: 3.15.14 -> 3.15.16
Date: Wed, 21 Oct 2026 07:45:35 +0000
Message-ID: <570477.c6310821047@nixpkgs.nixlore.dev>
In-Reply-To: <570477@nixpkgs.nixlore.dev>
References: <570477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570477#issuecomment-6310821047
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021074535.myLeq3aApWVpPQeV_xHMLqNlfznG1pD9eX-7tduYk9o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570477`
Commit: [`98e89372ed05fa24b4b184c5feb9f802c9fa2782`](https://github.com/NixOS/nixpkgs/commit/98e89372ed05fa24b4b184c5feb9f802c9fa2782) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98e89372ed05fa24b4b184c5feb9f802c9fa2782..pull/570477/head))
Merge: [`0c56e6d3464da8f11306f380ff1973d314758c9d`](https://github.com/NixOS/nixpkgs/commit/0c56e6d3464da8f11306f380ff1973d314758c9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39563098113/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zkzkgf2bl4pwvmkigcdwxd6yjlx445l-helm-diff-3.15.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3f307whd91qzf108ryqiajpvkrml552d-helm-diff-3.15.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5lp11nhw6cbvpimk80bqsp7f08v0d5l8-helm-diff-3.15.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-diff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-diff

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-diff
