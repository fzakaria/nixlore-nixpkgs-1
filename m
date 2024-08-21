From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Wed, 21 Aug 2024 00:31:08 +0000
Message-ID: <336200.rc1724133181@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1724130945@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1724130945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1724133181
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

Perhaps "opinionated" would be a better word as we do want to allow change requests for small things that have tangible technical merit for the change at hand but not "you should use pattern x here rather than pattern y" because you prefer pattern y.
