From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: 2.9.0 -> 2.10.0
Date: Tue, 06 Aug 2024 04:47:23 +0000
Message-ID: <330954.c2270374625@nixpkgs.nixlore.dev>
In-Reply-To: <330954@nixpkgs.nixlore.dev>
References: <330954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330954#issuecomment-2270374625
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330954` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- highfive
- highfive-mpi
- nixpkgs-manual

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.
