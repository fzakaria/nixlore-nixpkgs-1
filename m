From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Mon, 03 Nov 2025 00:22:05 +0000
Message-ID: <424904.r3409115824@nixpkgs.nixlore.dev>
In-Reply-To: <424904@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#pullrequestreview-3409115824
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome, and thanks for this contribution! I'm sorry it took so long for it to be reviewed.

I've left some comments/suggestions inline. Some additional overall things:
* The merge commits should not be present in this PR. Probably the easiest way to fix it is to run `git rebase -i $(git merge-base HEAD upstream/master)`
* The `nix fmt` commit should be combined with the "add ffmpeg support & refactor" commit. One way to do this would be to leave the nix fmt commit out of the rebase command above, and edit the "add ffmpeg support & refactor" commit in the rebase. Then when editing the commit you can run the formatter.
* Commits "2.4-unstable-2025-07-11 -> 2.4-unstable-2025-09-07" and "2.4-unstable-2025-09-07 -> 2.4-unstable-2025-10-26" should be combined into one. You can choose to squash the second into the first in the rebase command above.
