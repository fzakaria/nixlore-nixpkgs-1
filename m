From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bngblaster: 1.0.2 -> 1.3.0
Date: Wed, 11 Nov 2026 11:29:01 +0000
Message-ID: <585034.c6794609188@nixpkgs.nixlore.dev>
In-Reply-To: <585034@nixpkgs.nixlore.dev>
References: <585034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585034#issuecomment-6794609188
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111112901.PHfTBHyLTfyeUfkFxRrzNriZy0PokXhiA4dIhamcAjg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585034`
Commit: [`8f48fafe6b5671cc7cb730c5533697ea99056d07`](https://github.com/NixOS/nixpkgs/commit/8f48fafe6b5671cc7cb730c5533697ea99056d07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f48fafe6b5671cc7cb730c5533697ea99056d07..pull/585034/head))
Merge: [`a4501a784fb755638100f590cd44105e465eb97a`](https://github.com/NixOS/nixpkgs/commit/a4501a784fb755638100f590cd44105e465eb97a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43011986069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0jh0ivgz5dadybyfhkg6xcv85i19d4z6-bngblaster-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffxwban0y6jwwnr56lilzpknqwvhxpik-bngblaster-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bngblaster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bngblaster
