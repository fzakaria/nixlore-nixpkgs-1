From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 0.25.1 -> 0.26.1
Date: Fri, 02 Aug 2024 06:24:11 +0000
Message-ID: <331642.c2264651030@nixpkgs.nixlore.dev>
In-Reply-To: <331642@nixpkgs.nixlore.dev>
References: <331642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331642#issuecomment-2264651030
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 331642` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- stirling-pdf

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

stirling-pdf:

warning: attribute-typo
A likely typo in the `gradleFlags` argument was found, did you mean `cmakeFlags`, `makeFlags` or `qmakeFlags`?

Near pkgs/by-name/st/stirling-pdf/package.nix:38:3:
```
   |
38 |   gradleFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
