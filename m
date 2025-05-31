From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: bump elisp packages
Date: Sat, 31 May 2025 06:05:10 +0000
Message-ID: <412569.c2924431138@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569#issuecomment-2924431138
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * The only differences are newer versions
> > * List the new packages
> > * List the dropped packages
> 
> Could you elaborate why these are useful to know? I ask this because we will bump anyway regardless of added/dropped/bumped elisp packages.
> 
Ah, this exposes my lack of understanding of this type of reviews, then. From my clean slate state (as a new maintainer here), my review consisted of eyeballing the changes, verifying the three things I mentioned above. This, in my mind, constituted what my review process could contribute. But, from your responses below, it seems I’ve been missing out some key procedures here. 

> I personally think two meaningful things to know are as follows.
> 
> 1. The diff can be reproduced by other people to verify that the PR author does not change anything after running `update-from-overlay` script.
> 2. The new build failures and their fixes, upstream reports and so on.
> 
> I have a tool called [hydra-scraper](https://github.com/jian-lin/hydra-scraper) to generate PR descriptions providing these two kinds of things.

So, for me as a reviewer, I should then try to independently generate the same state by running `update-from-overlay` script, and that would allow me to ascertain that the PR you provide has been predictably generated, am I right?

Then, using your `hydra-scaper` tool (pointing to the `emacs-overlay` project, I suppose, find out about that.

Well, if I got that right, then I would suggest adding this procedure to the docs (not sure where, wiki, perhaps?), and perhaps including a pointer to that doc upon creation of these PRs. This will make sure that newcomers like me get it right the first time.
