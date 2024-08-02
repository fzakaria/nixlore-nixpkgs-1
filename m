From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snyk: 1.1292.1 -> 1.1292.2
Date: Fri, 02 Aug 2024 06:13:23 +0000
Message-ID: <331641.c2264637733@nixpkgs.nixlore.dev>
In-Reply-To: <331641@nixpkgs.nixlore.dev>
References: <331641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331641#issuecomment-2264637733
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 331641` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- snyk

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

snyk:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: EvalError
Cannot evaluate attribute ‘snyk’ in ‘/nix/store/y6ldaiynbswb59jsvpjfy8h80y53p59q-nixpkgs’.
