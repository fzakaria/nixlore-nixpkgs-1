From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] horizon-eda: 2.6.0 -> 2.7.0
Date: Tue, 10 Jun 2025 16:32:56 +0000
Message-ID: <414276.c2959936666@nixpkgs.nixlore.dev>
In-Reply-To: <414276@nixpkgs.nixlore.dev>
References: <414276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414276#issuecomment-2959936666
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've included the patch into th 2.7.0 release. It fixes the broker Python module :)
> 
> > > > This would still need to be squashed down into a single commit
> > > 
> > > 
> > > Sure, I could do this, but could you explain why? Keeping the commits like this would make `git blame` more useful.
> > 
> > 
> > https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
> 
> I think the convention just requires me to have separate commits per logical unit, which is what I did. Every commit has one purpose. Or am I misreading the convention?

Actually now that i re-read the convention it really is written pretty vaguely. Other maintainers have always urged me to squash down commits as long as they exclusively do changes on one package.
