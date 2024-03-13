From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Wed, 13 Mar 2024 12:22:59 +0000
Message-ID: <293312.c1994265363@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1994265363
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I do not agree on is that a package must be removed due to such a problem. For the time being, Yuzu builds for anyone who can access cache.nixos.org which is practically everyone.
> 

1. Nix allows pinning a rev of Nixpkgs. I see no problem here.
2. Nix is, primarily, a source-based package manager. It makes few to no sense to keep a buildscript for a source that does not exist anymore.
3. You yourself gave the example of packages that can't be cached. Then we have  exceptions to deal.

> Besides, we have lots of packages where the source isn't available anymore (or never was, proprietary software anyone?). We should strive towards having available sources (that's why we have the mirrors infrastructure) and not doing so warrants potentially marking a package as problematic but _removal_ is a complete overreaction IMHO.
> 

I don't think so. The upstream does not exist anymore, and keeping an expression for it makes few to no sense.
As an historical curiousity (fulfilled by the fact it is a VCS with (a huge) history), maybe, but as a build script? Nope.

> Some of our packages that have _far_ worse issues than the upstream source having died that are still in the tree and don't hurt anyone.

Hey, this is an argument for cleaning up the codebase, not an argument for keeping it bit-rotting!
