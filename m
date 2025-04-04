From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 04 Apr 2025 13:55:32 +0000
Message-ID: <380005.c2778802610@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2778802610
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just pushed a WIP rebase that resolves merge conflicts. I still need to go through the tree and fix any new instances of `==` or `!=`. Looks like one such usage was [picked up by CI](https://github.com/NixOS/nixpkgs/actions/runs/14266699531/job/39990229861?pr=380005), which is promising.

Like most treewide changes, it's a bit painful to keep this in-sync with master. I also haven't found a safe/reliable way to automate the change, so every time I rebase I have to manually grep for new cases of `Platform [=!]=`.

Therefore it'd be nice to expedite the review process once I've finished the rebase. :grinning: 

EDIT: this rebase is done
