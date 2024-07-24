From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 15:29:25 +0000
Message-ID: <329667.c2248308793@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#issuecomment-2248308793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why does adding setuptools help
> 
> It literally fails saying that it can't import `setuptools` at runtime 🙂

I think such an import doesn't exist in the most recent version of charmcraft. Maybe just updating is the best solution.
