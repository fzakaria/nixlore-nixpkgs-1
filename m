From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] discord: update all
Date: Wed, 16 Jul 2025 16:49:18 +0000
Message-ID: <424354.c3079435324@nixpkgs.nixlore.dev>
In-Reply-To: <424354@nixpkgs.nixlore.dev>
References: <424354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424354#issuecomment-3079435324
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the message above. I was kind of frustrated with having to rebase the pr 2 times.

> Link to the auto-generated PRs in this PR

I generally do this but forgot to do it in this pr, which was a mistake on my part.

> The "please backport" I don't know about, yet. I'd like to have better infrastructure for that, for example see #404408 - but we don't have that, yet. Also, I think, an update script can't cause labels to be set automatically... this would be kinda cool.

That would indeed be cool and a nice qol feature to have.

> re merge conflicts: I think I mentioned this once already, this can also be solved differently: The file could be re-organized, so that the respective lines for each package are not next to other packages - thus not causing merge conflicts on every merge.

I was started working on a rewrite of our Discord packages some time ago, but that kind of fell to the back of my todo list.

> TLDR: When there are auto-generated PRs which pass all tests and CI and have not been reacted to within a week, I will merge them. I can't keep all this information about which packages are OK to merge and which are not in my head, sorry.

I generally do this too; I was just a bit frustrated Sorry for letting that out on you.
