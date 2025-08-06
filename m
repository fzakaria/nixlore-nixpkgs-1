From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 06:41:54 +0000
Message-ID: <383165.c3157596673@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3157596673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The right thing to do is stop using Hadrian.

While I sympathize with this, too, this is not a practical approach to a fix anytime soon.

I think we really need to separate the discussions about "how to solve this correctly long-term" and "what's the least amount of hackery required to fix this now". Those *can* be different things.

We can't just bury our head in the sand and ignore the fact that TemplateHaskell has been broken for `pkgsStatic` for 1,5 years now. If we're going to wait until we're not using Hadrian anymore, we will probably wait another 5 years. At least.
