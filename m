From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge "master-with-treewide-nixfmt" into haskell-updates
Date: Sat, 05 Apr 2025 12:07:14 +0000
Message-ID: <395864.c2780687226@nixpkgs.nixlore.dev>
In-Reply-To: <395864@nixpkgs.nixlore.dev>
References: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864#issuecomment-2780687226
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As things stand, it is quite an arduous task reviewing the merge commit [2248aee](https://github.com/NixOS/nixpkgs/commit/2248aee58984c3378eaa093cfce29fed2f349b9e).

The only way to "review" the merge commit is by reproducing it and then looking at the diff (aka the manually resolved conflicts). This only confirms that I didn't sneak anything into that commit, though - not whether the merge-driver did alright.

> This looks like an adequate solution. [...] From a technical perspective, I'd agree that the merge driver is the better solution.

We have a merge conflict now, so I'll need to redo this.

How would you like to proceed? Should I push it directly to `haskell-updates` or would you like to reproduce it on this branch first?
