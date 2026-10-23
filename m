From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jailer: 17.2.1 -> 17.3.5
Date: Fri, 23 Oct 2026 06:31:53 +0000
Message-ID: <556132.c6358977653@nixpkgs.nixlore.dev>
In-Reply-To: <556132@nixpkgs.nixlore.dev>
References: <556132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556132#issuecomment-6358977653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023063153.ystwx5e0EmA-r9e1c_pvDE8385hF0pRRb14MyzK8nDg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556132`
Commit: [`e02b1616ba212dc4d325498f6b09b20c30da3d99`](https://github.com/NixOS/nixpkgs/commit/e02b1616ba212dc4d325498f6b09b20c30da3d99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e02b1616ba212dc4d325498f6b09b20c30da3d99..pull/556132/head))
Merge: [`b4fe0ab94a3f3a61f23565307f61c007e8d043ce`](https://github.com/NixOS/nixpkgs/commit/b4fe0ab94a3f3a61f23565307f61c007e8d043ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39911574592/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahiiqpp2f7y9bihy804h7gf31gap8c19-jailer-17.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbszbyz5cxgc3qyvziny5g5ki3vijfy4-jailer-17.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xh11hxmysj1jp0f31yyr1dwawidmk6fp-jailer-17.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jailer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jailer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jailer
