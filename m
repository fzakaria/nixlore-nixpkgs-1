From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless
Date: Mon, 09 Sep 2024 19:56:40 +0000
Message-ID: <338971.c2338963696@nixpkgs.nixlore.dev>
In-Reply-To: <338971@nixpkgs.nixlore.dev>
References: <338971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338971#issuecomment-2338963696
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/pull/339023#issuecomment-2328958177:

> > Why are there tests that are not `_pty` or `_interactive` in there? These shouldn't fail.
> 
> I did run a `git bisect` the other day and it started failing with the update of Git in nixos-unstable to 2.46.0. Users seem to be reporting issues with Git 2.46.0 as well, so I'm not sure we should disable those tests indeed:
> 
> * [Could not parse reference-transaction-line arxanas/git-branchless#1388](https://github.com/arxanas/git-branchless/issues/1388)
> 
> * [I have this problem when switching branches arxanas/git-branchless#1381](https://github.com/arxanas/git-branchless/issues/1381)
> 
> 
> Those issues don't seem to have been traced back to Git 2.46.0 yet, but "updates to Git" are mentioned in [arxanas/git-branchless#1321 (comment)](https://github.com/arxanas/git-branchless/issues/1321#issuecomment-2125636129)
