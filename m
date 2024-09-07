From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Sat, 07 Sep 2024 00:49:56 +0000
Message-ID: <338675.c2334975292@nixpkgs.nixlore.dev>
In-Reply-To: <338675@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#issuecomment-2334975292
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nobody is arguing for that extreme here. The intention is clearly to unlock usage of the merge bot in this case. Arguably, that's not even a no-op.

It's more of a no-op than mainProgram was, and that was in fact a mess.
And if you're arguing for this PR, then you are in fact arguing that:
* All PRs that simply move to by-name are valid, which in turn implies that
* The contribution guidelines don't matter (since no one has discussed PR'ing a change to them), and
* You're willing to sign up nixpkgs for PR spam (because the same argument would apply to every package, right?)

Or yknow, rather than PR spam, we could actually move on the treewide (#211832)?
(I don't know what's blocking the progress there, so I'd rather discuss there instead.)
