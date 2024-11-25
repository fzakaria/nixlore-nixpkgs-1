From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 22:03:53 +0000
Message-ID: <357053.r2459663443@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#pullrequestreview-2459663443
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a few more cases of `source $stdenv/setup` outside `pkgs/`. Added fixes for the simple ones, but still need to look into the last two commits I added.

FTR: I can't make any sense of this at all, yet, will probably leave it out of this PR:

https://github.com/NixOS/nixpkgs/blob/d225878f0f482617b5388450932ade6ec6927149/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch#L53

Putting in on draft until I looked at the last two commits again.
