From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Sat, 27 Sep 2025 06:56:01 +0000
Message-ID: <410730.c3341322097@nixpkgs.nixlore.dev>
In-Reply-To: <410730@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#issuecomment-3341322097
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not totally sure why I was pinged here 😅 but FWIW our [new package guidelines](https://github.com/NixOS/nixpkgs/blob/eeb12bd734acc270f419bd91936ebec41689026a/pkgs/README.md#quick-start-to-adding-a-package) don’t have any strict prohibition against adding software you wrote yourself, as long as it satisfies “How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.” and the other criteria.
> 
> I would personally generally discourage it for two reasons:
> 
>     1. Someone else being interested in adding and maintaining the package is a good proxy for whether it’s popular enough to be worth adding.
> 
>     2. Package maintainers can serve an important intermediate role between upstream and users. For instance, our packages sometimes disable features we consider user‐hostile that upstream would prefer to leave on. A package maintainer who is not the upstream maintainer can better act on behalf of the users, and I think that’s a good thing.
> 
> 
> I don’t think it’s inherently a blocker, though, especially if the software does something reasonably general‐purpose and the person adding the package is and will keep it actively maintained.
> 
> All that said, it seems a separate matter to this PR – if the question is about whether to keep a package maintained by its upstream, adding a NixOS module or not doesn’t affect that. Since we have no policy against a package like this, I don’t think it needs discussing here unless someone feels strongly enough about it to open a PR dropping the package.
> 
> I don’t feel qualified to leave a full review and I’ll leave handling this PR to the existing reviewers, but I’ve commented on two things I noticed.

Hi,

Thank you for taking the time to review this PR.
I understand, and you raise some interesting points.
In any case, I remain available for any questions.
Also, if, despite everything, a removal from nixpkgs is necessary, don't hesitate to ping me or open an issue, and I will take care of it personally.
Thank you again for your feedback and clarification on this matter.

Best Regards
