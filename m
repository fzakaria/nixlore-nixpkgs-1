From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Fri, 16 Aug 2024 08:30:39 +0000
Message-ID: <329455.c2293074736@nixpkgs.nixlore.dev>
In-Reply-To: <329455@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#issuecomment-2293074736
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow, `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` fails with `ModuleNotFoundError: No module named 'setuptools'`

You should rebase the PR's branch upon latest `master`, to be able to reproduce this without `nixpkgs-review`. The issue will probably be fixed by adding `setuptools` to the `nativeBuildInputs`.
