From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gollum: 5.3.3 -> 6.0.1
Date: Tue, 06 Aug 2024 05:26:39 +0000
Message-ID: <330840.c2270411918@nixpkgs.nixlore.dev>
In-Reply-To: <330840@nixpkgs.nixlore.dev>
References: <330840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330840#issuecomment-2270411918
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330840` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

2 packages built:

- gollum
- nixpkgs-manual

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.
