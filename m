From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite-tools: add missing libz dependency
Date: Wed, 07 Aug 2024 10:01:38 +0000
Message-ID: <332727.c2273095122@nixpkgs.nixlore.dev>
In-Reply-To: <332727@nixpkgs.nixlore.dev>
References: <332727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332727#issuecomment-2273095122
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 332727` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- spatialite_tools

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

spatialite_tools:

warning: EvalError
Cannot evaluate attribute ‘spatialite_tools’ in ‘/nix/store/sf46hr0ryyyqnjypbhj49b214bc3sqjp-nixpkgs’.
