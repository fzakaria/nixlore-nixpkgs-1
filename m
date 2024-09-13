From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Fri, 13 Sep 2024 11:34:57 +0000
Message-ID: <336200.rc1758703767@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1758441379@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1758441379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1758703767
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -317,6 +317,8 @@ GitHub provides reactions as a simple and quick way to provide feedback to pull
>  
>  Pull request reviews should include a list of what has been reviewed in a comment, so other reviewers and mergers can know the state of the review.
>  
> +Please be considerate about posting reviews that _only_ ask for changes that are stylistic in nature or easily fixed in treewides, so as to avoid stalling the PR.

I agree, and if everyone did as you do during review we would not have the problems we have today. The problem is that the path of least resistance when reviewing is to be as brief as possible. This often means (1) select offending line, (2) click "add suggestion", (3) make changes to offending line, (4) submit. Is that review forceful? Is it a non-blocking nit? It is entirely up to the reader to interpret what the code change suggestion is trying to communicate. If the avatar of the reviewer by chance has a frowny face, are they being forceful? You start grasping at straws.

I fail to see how your two suggestions address forcefulness. Could it be improved?
