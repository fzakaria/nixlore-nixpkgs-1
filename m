From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_28: 1.28.11+k3s2 -> 1.28.12+k3s1
Date: Fri, 16 Aug 2024 13:00:30 +0000
Message-ID: <334630.c2293468240@nixpkgs.nixlore.dev>
In-Reply-To: <334630@nixpkgs.nixlore.dev>
References: <334630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334630#issuecomment-2293468240
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Before back-porting it's necessary to back-port the PRs that adds the tests.
> 
> I'm not sure how much do we want to backport on second thought. Would it make sense to only backport version information and hashes similar to #335107?

Yes, that would be good.

Also, as there is infinite work, I think, we should be strategic on the actions we take, since time of everyone is limited, so it is fine to lag/ignore on back-ports that have failed, unless it blocks back-porting required to remove outdated K3s versions on NixOS releases. Stable users interested in newer features can always pick up from where we left.

On the other hand, if we don't back-port the new features, back-ports will fail for every new upgrade. So that might still make sense.

I don't have a perfect answer. It seems all answers are bad for different reasons. Phew...

Btw, thanks for helping in the upkeep. Certainly without your help I would not be able to keep the pace here.
