From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Fri, 13 Sep 2024 08:53:56 +0000
Message-ID: <336200.rc1758466373@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1758441379@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1758441379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1758466373
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Please be considerate about posting reviews that _only_ ask for changes that are stylistic in nature or easily fixed in treewides, so as to avoid stalling the PR.

Perhaps it should also be specifically talking about comments/feedback that request changes?

I can't speak for others, but personally I'm happy to give or receive feedback that takes the form _"you don't need to change this, but"_.

E.g. _"This isn't important here, but as an FYI the best practice is usually ..."_

Or _"This is purely stylistic, so you're welcome to ignore: if you do ... then nixfmt will handle this better."_

I see these as friendly advice or tips, and I don't think we should demonise this. At least so long as it's made clear that such feedback doesn't need to be addressed in order to merge a PR.
