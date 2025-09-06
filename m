From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sat, 06 Sep 2025 12:02:45 +0000
Message-ID: <422342.c3261960782@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3261960782
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be worth it here since we're not just removing a version of GHC, but can be done separately.

Another questions is whether we want to do the removals on master (or staging if not possible) in order to get them into master faster and thus quicker feedback from downstream. We can always merge/cherry pick changes back to haskell-updates (or: into haskell-updates and cherry-pick onto quicker paths, maybe a even better option).
