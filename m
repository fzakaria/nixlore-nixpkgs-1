From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: 1.2.11 -> 1.2.12
Date: Tue, 03 Nov 2026 05:11:36 +0000
Message-ID: <581796.c6596006429@nixpkgs.nixlore.dev>
In-Reply-To: <581796@nixpkgs.nixlore.dev>
References: <581796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581796#issuecomment-6596006429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103051136.IKgK80syAEsIIEfd5XTcXp6zJuwG0Nen2ttjl3bQJIU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581796`
Commit: [`201aac88310f1a3144f0d87060bb75c43fce7493`](https://github.com/NixOS/nixpkgs/commit/201aac88310f1a3144f0d87060bb75c43fce7493) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/201aac88310f1a3144f0d87060bb75c43fce7493..pull/581796/head))
Merge: [`4e3dbcb88b3abbd47a50b7aa445398b1abf1d402`](https://github.com/NixOS/nixpkgs/commit/4e3dbcb88b3abbd47a50b7aa445398b1abf1d402)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582097747/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lq3ad4c6mgi69njky60v0q53b22mri7i-doublecmd-1.2.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mi7zc407g2vmfcnsc721433i5pfa0kwj-doublecmd-1.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doublecmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doublecmd
