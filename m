From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: polymc
Date: Wed, 18 Dec 2024 05:20:02 +0000
Message-ID: <365781.c2550362914@nixpkgs.nixlore.dev>
In-Reply-To: <365781@nixpkgs.nixlore.dev>
References: <365781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2550362914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orvitpng 

>  The project still has good code and has features that I personally find can be preferential to the implementation in forks of it.

If you can elaborate/cite specific core features that PolyMC has over Prismlauncher that would be helpful to know for building your case. If (for example) PolyMC implements feature "foobar" in a way that you personally prefer compared to the same implementation by Prismlauncher that isn't a good enough reason to have both packages available in nixpkgs proper in my opinion. If you can also find more users (specifically NixOS & nixpkgs users) who prefer PolyMC and are willing to share why here then it would also help your case.

As others have mentioned before, Prismlauncher is far more active than PolyMC (just going off surface level GitHub metrics alone, comparing the two side by side is a night and day difference). My main point here is if you really like a feature that PolyMC has, why not open up the issue with the Prismlauncher maintainers so those changes could benefit everyone.  

> To expand on the argument that PolyMC is problematic because it's "built by bigots,"

- https://polymc.org/news/what-happened/
> A team restructure occurred that unfortunately led people to spread false information about the state of our metadata
and update servers. However, these remain safe to users, and we're dedicated to the privacy and security of PolyMC users now and in the future.

PolyMC maintainers, to my knowledge, have not apologized/owned up to how their removal of the code of conduct has hurt users and seem to brush it under the rug. Instead they lie by omission and claim that they were the victims by rogue team members (and seemingly don't bother with providing any sort of proof or rebuttal). Re-including PolyMC in nixpkgs would mean considering this acceptable behavior that can be overlooked. If you could get PolyMC to revert their CoC removal, I'd personally be impressed. 

This isn't solely a "built by bigots" issue, it's a "built by liars" issue as well. They just happen to overlap a lot of the time. 

As [this nixpkgs contributor said over two years ago](https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284453877)

>  I totally get your point, but I don't see a contradiction to what I said. And this is not a question of security or safety, but one about trust.
