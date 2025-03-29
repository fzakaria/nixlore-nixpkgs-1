From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 29 Mar 2025 11:17:00 +0000
Message-ID: <391950.c2763303065@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2763303065
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can just default to _always_ compile with `clang` as mentioned in [postgresql: always build with JIT enabled #391950 (comment)](https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2008366744) and change the reverse dependencies to do the same

I think this is the better approach, so did that in a fixup commit. Still looking for that (at least) second reverse dependency, which needs a fix for their compiler - currently running nixpkgs-review on this PR.

Also rebased on staging earlier and resolved merge conflicts.
