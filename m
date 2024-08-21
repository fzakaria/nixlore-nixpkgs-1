From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Wed, 21 Aug 2024 00:36:07 +0000
Message-ID: <336200.rc1724135572@nixpkgs.nixlore.dev>
In-Reply-To: <336200.patch.9e6fc4503d53@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.patch.9e6fc4503d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1724135572
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Pull request reviews that only nitpick things that are easily fixed in treewides cause unnecessary friction and are better left unposted. Nitpicks may however accompany blockers.

> Nitpicks may however accompany blockers.

This creates the weird incentive to find a blocker to justify many nitpicks.

I like [C4's guideline on this](https://rfc.zeromq.org/spec/42/#24-development-process):

> 14\. Maintainers SHALL NOT make value judgments on correct patches.
> 
> 18\. Any Contributor who has value judgments on a patch SHOULD express these via their own patches.

In general I'd like to move more towards C4, which is well elaborated [here](https://hintjens.gitbooks.io/social-architecture/content/chapter4.html) (highly recommended reading).
