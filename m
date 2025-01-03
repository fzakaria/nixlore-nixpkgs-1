From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Fri, 03 Jan 2025 22:31:10 +0000
Message-ID: <369729.c2569894282@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2569894282
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > some of them are leaning towards consensual style
> 
> There is no such consensual style. That'd require an RFC as that'd be a broader community decision.
> 
> We have that for formatting now but not for which patterns to use in derivations.
> 
> Unless there is a very good technical reason (tag or finalAttrs do not reach this bar), you're free to choose any solution.
> 
> Of course you as a reviewer can make the author aware of the existence of such patterns but you shouldn't insist on them until explicit community consensus exists.
> 
> > For instance, using `tag` is something that is currently being enforced treewide (#368177).
> 
> It's being migrated because it's seen as an obvious improvement over the `refs/tags/` boilerplate case but no migration from rev is planned and nothing is being enforced. If someone really wanted to remain on `refs/tags/`, sure. Again there is no consensus or significant issue.
> 
> > Nevertheless, I also acknowledge that I tend to nit-picking too much. Thank you for your feedback.
> 
> Nitpicks are fine to make but their purpose should be information, not gatekeeping IMHO. You should explicitly mark them as such and not require them to be followed.
> 
> When I only have nitpicks or even some minor non-nickpick requests I usually even signal approval to make it clear that following these is optional.

Understood, thanks for sharing your point of view.
