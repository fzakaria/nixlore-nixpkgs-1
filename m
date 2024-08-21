From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Wed, 21 Aug 2024 00:38:00 +0000
Message-ID: <336200.rc1724136414@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1724130676@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1724130676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1724136414
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Pull request reviews that only nitpick things that are easily fixed in treewides cause unnecessary friction and are better left unposted. Nitpicks may however accompany blockers.

What I also prefer to do these days is approve the PR with a set of nitpicks. By doing this, I try to convey that I'd accept the PR as is but would prefer the nitpicks to be solved. Usually people fix them the next day and I merge but if they don't it should be merged as is a few days later. Perhaps we should establish that as a standard so that other committers can just merge when they see the latter case.

I wish we had some sort of automation that would queue a merge for a week from now if nothing changes. (If the contributor made changes in the mean time, I'd get pinged and can just merge manually.)
