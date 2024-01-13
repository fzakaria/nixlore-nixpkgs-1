From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamviewer: 15.38.3 -> 15.49.2
Date: Sat, 13 Jan 2024 19:57:43 +0000
Message-ID: <276948.c1890753168@nixpkgs.nixlore.dev>
In-Reply-To: <276948@nixpkgs.nixlore.dev>
References: <276948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276948#issuecomment-1890753168
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 276948` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- teamviewer: plain log <https://termbin.com/hc3b>
- teamviewer.dev: plain log <https://termbin.com/i7it>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

teamviewer:

warning: EvalError
Cannot evaluate attribute ‘teamviewer’ in ‘/nix/store/n0vz551ys4f93jcyyb7660fqiazcbc5c-nixpkgs’.
