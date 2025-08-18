From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 07:14:09 +0000
Message-ID: <425040.c3195413661@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3195413661
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. There was no good way for me to find this thread. I had to look for all closed package requests, sort by updated time, and look through pages of them to find one that had a comment that linked here. There was no explanation as to who wolfgangwalther is or why they closed my package request.

You're right, I could have done better on that. Although the response rate is not that high, yet - less than 10 out of >500 issues. So I guess most of these issues really were stale / abandoned. Having 500 backlinks to this issue would also not be that helpful for the discussion here.

I just pinned this issue, maybe that makes it easier to find in case someone is confused about that closing.

> 2. The reason is "not planned". What does this tell someone who submitted an issue? More importantly, what does it tell someone who's thinking about packaging a project, searches "nixpkgs ", and finds the "closed as not planned" issue? I could see this discouraging someone from packaging said project, because it seems that someone (?) has already rejected the idea of packaging it.

I see your points, but I think that choice is the best available. I actually went through every issue manually and checked whether there was already a PR linked that was supposed to close this (then closed as completed) or whether there were other issues linked that asked for the same (then closed as duplicate). Closing all of them as "completed" would just not be right. The button for "not planned" actually has more info in the subtext as "won't fix, can't repro, stale". So "stale" seemed like the right choice for closing.

> I have a "package request denial" template on my saved github replies that might have been useful, at least for the five issues that are still open:

The five issues that I left open for now are these were the author actually posted some *code* as well. This is as close to a "PR" as an issue can get, so I didn't want to throw that example code away just yet.

That template is good, though!

> If we're going to have a template, and auto-close it, why not just make it an acceptable "package request" that is clear about expectations? We can tell users it's going to be auto-closed and still do so. Is there a problem with having extra closed issues?

I'm not exactly sure what you're saying here @adamcstephens - should we auto-close these or are they "acceptable", and what does it mean if they're both? What are those expectations? :)
