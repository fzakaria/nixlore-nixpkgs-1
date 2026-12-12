From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ha-mcp: allow local networking on darwin,python3Packages.ha-mcp: disable busy port tests on darwin
Date: Sat, 12 Dec 2026 11:44:44 +0000
Message-ID: <601006.c7650969867@nixpkgs.nixlore.dev>
In-Reply-To: <601006@nixpkgs.nixlore.dev>
References: <601006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601006#issuecomment-7650969867
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601006`
Commit: [`5d3ee58d017237482362c59302d23cf2bac68ede`](https://github.com/NixOS/nixpkgs/commit/5d3ee58d017237482362c59302d23cf2bac68ede) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d3ee58d017237482362c59302d23cf2bac68ede..pull/601006/head))
Merge: [`1d252bca5e7db65e74d2bb3b6a8526b13e5c79d0`](https://github.com/NixOS/nixpkgs/commit/1d252bca5e7db65e74d2bb3b6a8526b13e5c79d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48953460660/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f04vmz70bdmpbq4nqmhsq8x8h4nrr4ji-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/aapq4n9qda1wg67zkja1k9x5sl7mabzj-python3.14-ha-mcp-9.1.0 \
  /nix/store/igp4137ihzc8l3cv7p1aqaq08nbicmn3-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/z7wwapwlnfl66cd805sdfgnq24fwzal5-python3.14-ha-mcp-9.1.0 \
  /nix/store/y66k1dmkm3vw7623va3fr1f3b3f7ijjw-python3.13-ha-mcp-9.1.0 \
  /nix/store/5d9rwv7syf2r0ir7sjcndxn4xv82g32c-python3.13-ha-mcp-9.1.0-dist
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp
