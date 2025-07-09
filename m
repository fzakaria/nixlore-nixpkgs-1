From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [25.05] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Wed, 09 Jul 2025 16:48:13 +0000
Message-ID: <421135.r3002288995@nixpkgs.nixlore.dev>
In-Reply-To: <421135@nixpkgs.nixlore.dev>
References: <421135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421135#pullrequestreview-3002288995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please backport all these commits with `git cherry-pick -x`, otherwise I have to check every single commit. *Especially* when the commits have conflicts, because then I can get a diff of diffs in the automated review.

If it's easier, after the fact, for you, you can also add the respective lines in the commit message with the right hashes for those commits manually. Just make sure they have the same format as some of the properly cherry-picked commits.
