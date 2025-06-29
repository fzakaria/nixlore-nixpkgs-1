From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc902Binary: init at 9.0.2
Date: Sun, 29 Jun 2025 15:12:30 +0000
Message-ID: <411397.c3016778065@nixpkgs.nixlore.dev>
In-Reply-To: <411397@nixpkgs.nixlore.dev>
References: <411397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411397#issuecomment-3016778065
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did this regress since merging this PR?

I tried building `haskell.packages.ghc94.hello` on darwin on e941d4686f46202f15dfc9de19141e299ef7de7d (the commit that merged this PR), but at this stage I can't build some python dependencies, so hard to bisect.
