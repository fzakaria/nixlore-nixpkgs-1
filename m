From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sratoolkit: 2.11.3 -> 3.1.1, build from source
Date: Mon, 29 Jul 2024 19:10:19 +0000
Message-ID: <326174.c2256702199@nixpkgs.nixlore.dev>
In-Reply-To: <326174@nixpkgs.nixlore.dev>
References: <326174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326174#issuecomment-2256702199
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 326174` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- ncbi-vdb
- sratoolkit

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sratoolkit:

warning: EvalError
Cannot evaluate attribute ‘sratoolkit’ in ‘/nix/store/czvrsx8xjs9v14x3qy7v63djr1dlladz-nixpkgs’.
