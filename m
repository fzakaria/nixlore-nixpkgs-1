From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Wed, 26 Mar 2025 16:00:45 +0000
Message-ID: <393213.r2717808678@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#pullrequestreview-2717808678
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I think the only blocker here is deciding whether we want to do this, or continue to hack around it only in the LLVM build, or fight Apple/LLVM expectations about what the triple should look like.

Fighting Apple and LLVM sounds like unneeded pain when the patch is as clear and concise as this one is. I'd be happy with 10x the number of changes through the tree if it means aligning with upstream expectations on the default upstream compiler. The fact that _most_ of these changes were deletions and removals of platform mentions was also good to see.

I'd hate to wait for 25.11 for something like this. I'm in favor of merging it once we have assurance on its technical merits.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
