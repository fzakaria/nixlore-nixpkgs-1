From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddclient: 3.11.0 -> 3.11.1
Date: Thu, 26 Oct 2023 04:46:56 +0000
Message-ID: <263440.r1698712346@nixpkgs.nixlore.dev>
In-Reply-To: <263440@nixpkgs.nixlore.dev>
References: <263440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263440#pullrequestreview-1698712346
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 263440` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- ddclient

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ddclient:

got build log for '/nix/store/0pw3bvgvp61a3k73ny0jvzsdl0myjm6y-perl5.38.0-ddclient-3.11.1' from 'daemon'
When evaluating attribute ‘ddclient’:
warning: unused-argument
Unused argument: `iproute2`.
Near pkgs/tools/networking/ddclient/default.nix:1:55:
```
  |
1 | { lib, fetchFromGitHub, perlPackages, autoreconfHook, iproute2, perl, curl }:
  |                                                       ^
```

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
