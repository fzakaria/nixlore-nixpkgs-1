From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Thu, 22 Feb 2024 22:09:06 +0000
Message-ID: <289664.c1960399312@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-1960399312
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If and when pnpm changes their store format

this isn't often from my experience with vesktop; seems to be working well in pot as well. 
i'm not trying to say this isn't an issue at all, but it's not one big enough to go and maintain our own separate lockfile

> This package shouldn't have been approved and merged in that state.

this is very subjective

> Because when pnpm is updated and breaks our FODs, we have more churn to go through. Whereas creating lock files can easily be automated through update scripts if needed.

i would argue the churn required to update the hash is less than or equal to - as the comment in says in the current revision - "[the work required] to test the result thoroughly as dependency versions may differ from the release". we shouldn't be sacrificing the use of upstream's *tested* set of dependencies for marginal at best productivity gains through only *some* automation (that hasn't even been implemented)

couldn't we also update the FOD hash through an update script?
