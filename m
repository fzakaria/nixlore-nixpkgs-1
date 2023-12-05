From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 00:43:55 +0000
Message-ID: <270537.r1763705406@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#pullrequestreview-1763705406
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm filling in to review since @infinisil indicated that he doesn't have time to give this a full review.

I think this is still okay to merge with just one small change.  In particular, I'm not too concerned that the `pkgs/by-name` function might (hypothetically) in the future have different requirements than `lib.packagesFromDirectory`.  If we ever get to that point it won't be hard to split the two implementations, but as far as I'm concerned the fact that this can be reused to power`pkgs/by-name` functionality in its present state is a feature.
