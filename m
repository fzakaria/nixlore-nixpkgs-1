From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: 1.3.10 -> 2.0.0
Date: Sat, 21 Nov 2026 21:46:59 +0000
Message-ID: <591414.c7069716356@nixpkgs.nixlore.dev>
In-Reply-To: <591414@nixpkgs.nixlore.dev>
References: <591414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591414#issuecomment-7069716356
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121214659.0_6FQ3nEjQ6ux5RNkBzqG8lGyfdddzZwqjIvuLFgk7U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591414`
Commit: [`bc2f357972456ae85115dd32137b2fd1297c68e3`](https://github.com/NixOS/nixpkgs/commit/bc2f357972456ae85115dd32137b2fd1297c68e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc2f357972456ae85115dd32137b2fd1297c68e3..pull/591414/head))
Merge: [`6b9aee9c0cda9c36159f7e7ebd84344b25a1c38c`](https://github.com/NixOS/nixpkgs/commit/6b9aee9c0cda9c36159f7e7ebd84344b25a1c38c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953089521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rj3b957gl6r82rawddknyiljgs47srkj-soloist-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z20b4z9qcz4s8hl9c1w4b7r9hb09jxf0-soloist-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- soloist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- soloist
