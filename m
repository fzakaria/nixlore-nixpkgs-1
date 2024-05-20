From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Mon, 20 May 2024 20:08:07 +0000
Message-ID: <312549.c2121124460@nixpkgs.nixlore.dev>
In-Reply-To: <312549@nixpkgs.nixlore.dev>
References: <312549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549#issuecomment-2121124460
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AIUI cherry-pick -x adds a line referencing the commit it's coming from - I've done that (and referenced the PR).

I see you link that PR in the description.

What I ask is that you also reference the backported commit hash `ff0f4540c088913db38d9a5006b4a85e768c9ae5` in the commit message like what `git cherry-pick -x` gives you.

> as the commit message notes - I've changed it to match the rest of the module's args in 23.11

I see you add `lib.mkDoc` here.

I suggest an auto-backport because the addition of `lib.mkDoc` is, in my opinion, only cosmetic and the auto-backport references to both the PR and the commit hash properly.

> And it's not a cherry-pick (neither manual nor auto-backported)

Usually, a manual backport indicates modifying the `cherry-pick`ed commit, either in place or in a new commit.

> Could you make some changes such as PR title

Not sure if you missed this suggestion or you intend to not do this.  Anyway, I have changed it because I see no harm of it.  Hope you do not mind.
