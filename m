From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polonium: move to by-name, add HeitorAugustoLN to maintainers
Date: Sun, 11 Aug 2024 13:25:20 +0000
Message-ID: <333050.c2282760874@nixpkgs.nixlore.dev>
In-Reply-To: <333050@nixpkgs.nixlore.dev>
References: <333050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333050#issuecomment-2282760874
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 333050` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- polonium

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

polonium:

got build log for '/nix/store/kv3sbcxgw7nhi9gdg53nig85rhcbw5z9-polonium-1.0rc' from 'https://cache.nixos.org'
When evaluating attribute ‘polonium’:
warning: attribute-typo
A likely typo in the `dontNpmBuild` argument was found, did you mean `dontBuild`?

Near pkgs/by-name/po/polonium/package.nix:33:3:
```
   |
33 |   dontNpmBuild = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
