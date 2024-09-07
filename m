From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910 05/09 fixes of some packages
Date: Sat, 07 Sep 2024 20:40:13 +0000
Message-ID: <340116.c2336433773@nixpkgs.nixlore.dev>
In-Reply-To: <340116@nixpkgs.nixlore.dev>
References: <340116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340116#issuecomment-2336433773
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fixes in specific are mainly hoogle dependencies + dependencies of my own latest project. I thought to contribute them as it could save someone some time.
I understand your concerns and yes unless we evaluate a subsection of the package set, eventually some fixes will become stale but i don't see how that is any worse than not accepting the fixes.
if that is not enough maybe we could build packages with alternative GHC versions only if the package has a maintainer on nixpkgs for that package.
