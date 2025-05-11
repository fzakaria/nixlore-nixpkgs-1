From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sun, 11 May 2025 14:14:17 +0000
Message-ID: <282798.c2869893082@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2869893082
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it feels like the order is reversed, and I would like to merge first and move forward with the process of fixing the problems

At the very least, if we need to revert later, reverting a treewide should be independent of the breaking change; we've seen issues in the past when trying to tackle both in the same PR. Merge conflicts also get much more onerous to handle.

> I’m going to read up on what happened here and split this PR into just the `importCargoLock` fixes, as @TomaSajt already split off the `fetchCargoVendor` ones.

@winterqt based on my thoughts above: separate PR would be safer. (As long as they get credit for their work via `Co-authored-by:` or cherry-pick or so on)
