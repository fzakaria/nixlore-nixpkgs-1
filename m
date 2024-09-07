From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Sat, 07 Sep 2024 13:19:04 +0000
Message-ID: <305392.c2335185654@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2335185654
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does enableDocs imply enableHaddock? Is that why you made the condition for the former more strict?

It's been a while since I wrote that change, so I can't remember.
One would have to try `enableDocs = true; enableHaddock = false` and see, because I can't find anything in the GHC documentation that suggests that one implies the other.
