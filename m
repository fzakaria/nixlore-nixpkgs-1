From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] haskellPackages: Stackage 23.17 -> 23.19
Date: Thu, 24 Apr 2025 08:34:06 +0000
Message-ID: <401105.c2826802247@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105#issuecomment-2826802247
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe those are genuine conflicts between master and staging? But normally the merge job should prevent those from reaching our branch, right?

There were real conflicts between master and staging which have been resolved by now, as can be seen in the actions log: https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-6h.yml

But we still have those merge conflicts here. And they are becoming more and more. Edit: Correction, the previous merge conflicts we had were resolved, now we only have haskell-related merge conflicts.

We now have merge conflicts in haskell related files as well. Is this the first time we merged haskell-updates into staging? If so, I think this will not work. Since staging will always be ahead of us for one iteration of haskell-updates until staging-next has been merged. And this will lead to this branch being always conflicted.
