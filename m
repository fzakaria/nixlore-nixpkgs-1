From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Wed, 13 Dec 2023 00:23:31 +0000
Message-ID: <273220.c1853070964@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1853070964
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the concrete proposal I have for this policy change here is to make a new PR, but include RFC-like sections, such as Motivation, Disadvantages, Alternatives, etc. in the description. Then after initial feedback is addressed, we announce it on Discourse (and other channels) 10 days ahead of the planned merge, such that more people have the chance to see it and give feedback. This gives us most of the benefits of RFCs with much less overhead.

If we agree on the current PR not being the way to go, I would have a different proposal:

@RaitoBezarius and other participants identified some important concerns here. What surprised me is that these didn't seem to have found their way into issue reports before, considering that the current policy has been around for years without severe changes.

I think these concerns deserve attention on their own, and not just being used to propel an exclusionist community reshape. So I'd propose to open issues on them, and if some of them turn out to require much discussion, possibly move them over to Discourse. Nix* has attracted many skilled engineers, so I would be surprised if we would require even one year to come up with suitable technical solutions.
