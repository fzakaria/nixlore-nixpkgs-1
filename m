From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Sun, 25 Aug 2024 18:03:01 +0000
Message-ID: <336200.rc1730404712@nixpkgs.nixlore.dev>
In-Reply-To: <336200.patch.9e6fc4503d53@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.patch.9e6fc4503d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1730404712
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Pull request reviews that only nitpick things that are easily fixed in treewides cause unnecessary friction and are better left unposted. Nitpicks may however accompany blockers.

Some random ideas, mix'n'matched

```suggestion
Pull request reviews that only ask for non-functional ("cosmetic", "stylistic", "meta") changes ("nitpicks") are better left unposted to reduce friction and avoid stalling the PR. Decisions about stylistic changes are better made in global, "treewide", commits and enforced using CI. A "nitpick" is never a blocker, but may accompany a blocker.
```

I'm also pondering the thought of elaborating "Decisions ... are better made in global" with "if they are worth the making"
