From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert (parts of) "Treewide cleanup meta description"
Date: Sun, 16 Jun 2024 15:59:31 +0000
Message-ID: <320283.c2171752437@nixpkgs.nixlore.dev>
In-Reply-To: <320283@nixpkgs.nixlore.dev>
References: <320283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320283#issuecomment-2171752437
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some reviewers have previously requested that articles be added. Some distributions enforce the article and some don't.

And I've been nitted in both directions; that's the strongest indicator to just add a rule to stop the nits. At least this direction has precedent from other distros and has some logic.

> This is merged faster than most "add new package" PRs I've seen.

I can't argue with that, I guess, since some package inits  (even those in good shape) have never been merged, so merging at all is faster than never. I can only assume that since 5 different committers commented (which is also quite rare, usually everyone ignores treewides for weeks) and dozens of reviewers were tagged, but no one raised an objection, it was considered uncontroversial.
