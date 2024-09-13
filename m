From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: discourage nitpicking
Date: Fri, 13 Sep 2024 10:26:14 +0000
Message-ID: <336200.rc1758614077@nixpkgs.nixlore.dev>
In-Reply-To: <336200.rc1758556507@nixpkgs.nixlore.dev>
References: <336200@nixpkgs.nixlore.dev> <336200.rc1758556507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336200#discussion_r1758614077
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

Just because a handful of prolific contributors has taken upon themselves to push through these preferences via a bunch of treewide PRs and reviews doesn't mean that these preferences are necessarily wanted by the larger community, nor even acknowledged as actual improvements. The lack of documentation of these preferences is in part due to a lack of consensus. One of the beauties of nixpkgs IMO is how it is an incredible pool of domain knowledge where each ecosystem has developed their own preferences and styles that suit their needs.

> **We all know that** there is an order in packaging attributes

(emphasis mine) This is debatable.
There is set execution order, yes, but there are other factors to consider, like for example code locality. Some prefer to list all inputs right below `src`, while others prefer to interlace them between the `*Phase` scripts. Because there is no established consensus on this, [attribute-ordering](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md) is the first rule in nixpkgs-hammer I disable, even though I myself have a strong preference for how to order the attributes.
