From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbar: init at 0-unstable-2026-08-12
Date: Tue, 20 Oct 2026 02:12:12 +0000
Message-ID: <422396.c6281720646@nixpkgs.nixlore.dev>
In-Reply-To: <422396@nixpkgs.nixlore.dev>
References: <422396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422396#issuecomment-6281720646
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 422396`
Commit: [`d8f93a2b5cd0aa9865b6a69b587ebe8b2f26fe99`](https://github.com/NixOS/nixpkgs/commit/d8f93a2b5cd0aa9865b6a69b587ebe8b2f26fe99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8f93a2b5cd0aa9865b6a69b587ebe8b2f26fe99..pull/422396/head))
Merge: [`cddd40c156e61a815e0add230cb8edf584624df6`](https://github.com/NixOS/nixpkgs/commit/cddd40c156e61a815e0add230cb8edf584624df6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39357017062/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl6g69kb3y41kvrasdlj6p1w5x5cbyp6-sysbar-0-unstable-2026-08-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfcif8ipv1559lykzr0r22x9ma79px05-sysbar-0-unstable-2026-08-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sysbar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sysbar

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
