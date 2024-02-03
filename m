From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfmixtool: fix build
Date: Sat, 03 Feb 2024 07:53:02 +0000
Message-ID: <285893.c1925203456@nixpkgs.nixlore.dev>
In-Reply-To: <285893@nixpkgs.nixlore.dev>
References: <285893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285893#issuecomment-1925203456
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 285893` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- pdfmixtool

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

pdfmixtool:

warning: EvalError
Cannot evaluate attribute ‘pdfmixtool’ in ‘/nix/store/q41xv68sh4q4pz66fdf58zilrqai2g06-nixpkgs’.
