From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Fri, 21 Mar 2025 17:08:57 +0000
Message-ID: <391520.c2743966595@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2743966595
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > We should keep the commit history clean- can we squash the fixups?
> > 
> > 
> > I split everything into atomics commit for the review.
> > Indeed, the goal is to merge, but should I do it know?
> > Please be mindful of my time, git manipulations like that take time and can be error-prone.
> 
> The commit conventions specify that fixups should be squashed if I understand this correctly:
> 
> https://github.com/NixOS/nixpkgs/blob/34d74de2485e173ddd16f321d3373e37aa0039b6/CONTRIBUTING.md?plain=1#L498-L499

Thank you for the link; it was very informative.

Sorry, I meant "now" (not "know") in my original message.

I was asked to split everything into atomic commits for the review and then rebase once we agree on all the changes ([discussion](https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006525475)). At least, that's how I understood it.

I will rebase, but I want to avoid unnecessary git manipulations unless a commit needs to be split because it doesn't meet the first commit convention (each commit must be a logical unit, though logical unit is likely subject to interpretation).
