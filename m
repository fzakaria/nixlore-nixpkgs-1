From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge "master-with-treewide-nixfmt" into haskell-updates
Date: Sat, 05 Apr 2025 12:24:25 +0000
Message-ID: <395864.c2780695364@nixpkgs.nixlore.dev>
In-Reply-To: <395864@nixpkgs.nixlore.dev>
References: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864#issuecomment-2780695364
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's okay with you, I'd say update this PR and I'll reproduce the merge commit and merge then?

Did that. The latest merge-base was 3b48b2eb41f0bcd2c0551cd1c2457fdae806c7a3.

Since you fixed `regenerate-hackage-packages.sh`, I also ran it and confirmed it works with the added `nixfmt`. There were a few pending changes from `haskell-updates`, applied.
