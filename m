From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Wed, 21 Aug 2024 01:04:53 +0000
Message-ID: <336200.rc1724150364@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1724135572@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1724135572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1724150364
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Pull request reviews that only nitpick things that are easily fixed in treewides cause unnecessary friction and are better left unposted. Nitpicks may however accompany blockers.

I have some thoughts about committer vs. contributor time and activation energy and the context switch overhead of reviewing vs. patching here that make me worry that the expectation to provide all not‐absolutely‐critical feedback as separate PRs from the reviewer will be a net drag on maintainer resources over time, but they’re not fully‐formed enough for me to express them other than by gesturing broadly at them here. (This is, admittedly, probably partly a workflow problem. But we’re stuck on GitHub for now…)
