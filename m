From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Wed, 21 Aug 2024 00:37:26 +0000
Message-ID: <336200.rc1724136148@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1724130676@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1724130676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1724136148
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Pull request reviews that only nitpick things that are easily fixed in treewides cause unnecessary friction and are better left unposted. Nitpicks may however accompany blockers.

I usually avoid pushing to contributor forks, and sending a PR to their fork usually results in a merge commit they have to clean up.

Most of the time I add code `suggestion`s, sometimes if it is only stylistic issues or some poor but benign use of `pname`, I let it slide and leave it for cleanup treewides. If I discover a unrelated issue while reviewing something, prefer not to stray from the scope of the PR and rather go and fix it in a separate PR.
