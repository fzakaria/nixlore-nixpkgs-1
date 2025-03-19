From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: Fix reading generations for primary profile and specialisations
Date: Wed, 19 Mar 2025 16:49:41 +0000
Message-ID: <391210.c2737371641@nixpkgs.nixlore.dev>
In-Reply-To: <391210@nixpkgs.nixlore.dev>
References: <391210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391210#issuecomment-2737371641
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This was discussed on Matrix, this isn't a big problem.
> 
> Context? In a public Matrix instance?

In #dev:nixos.org. I've asked people's opinions about the 50/72 rule, where the general consensus seems to be that it's unenforceable without a lint and would be a trivial nitpick spammed in reviews. In hindsight, I agree with this. Your comment still applies, the commit message should probably be hard-wrapped. My comment about the 50/72 rule is unenforceable and could not be adopted in nixpkgs so I won't be nitpicking over it.

TL;DR: my comment doesn't apply and this discussion doesn't involve your comment, so no worries. I'd suggest the commit summary (first line) be untouched (it probably couldn't be made shorter) but the rest (the commit body) wrapped at whereever @boomshroom wants (just don't make single line paragraphs and it's good). Nitpicky stylistic choices about commit messages usually shouldn't block the PR.
