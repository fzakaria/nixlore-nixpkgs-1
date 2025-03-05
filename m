From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clearup and add examples when to squash commits
Date: Wed, 05 Mar 2025 09:55:18 +0000
Message-ID: <387164.c2700417006@nixpkgs.nixlore.dev>
In-Reply-To: <387164@nixpkgs.nixlore.dev>
References: <387164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387164#issuecomment-2700417006
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, what I meant in my comment that you linked to, is that there is no policy of squashing all commits in every PR (as you asked me to do in that PR). It's perfectly fine, and even recommended, to have multiple commits in a PR when they each have intrinsic value and when they make it easier to understand the changes proposed in that PR.

There is however already a policy of squashing fixup commits, which you linked to yourself, and the examples you gave where people asked you to squash commits, fall (to me) clearly in this category.

So I think the issue here is that you have difficulties discerning between these two cases. I will admit that there might be some grey area where there is room for interpretation, but the examples you shared seem pretty clear cut to me.
