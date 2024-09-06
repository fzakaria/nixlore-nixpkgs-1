From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Fri, 06 Sep 2024 21:08:49 +0000
Message-ID: <338675.c2334813758@nixpkgs.nixlore.dev>
In-Reply-To: <338675@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#issuecomment-2334813758
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems integrating the package into the by-name structure does not just have superficial effects

See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines.
The reasoning is that _it is superficial_ and simply causes PR spam if everyone moves their packages one-by-one with no other substantial changes, same goes for reformatting. We had this churn with meta.mainProgram, let's not repeat that here.

As there's no substantial change that wouldn't already be covered by a treewide, I'd vote to close this PR.
