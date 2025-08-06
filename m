From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 16:31:10 +0000
Message-ID: <383165.c3160831230@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3160831230
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what's missing for me to be even able to judge that for myself is *some* kind of bigger picture. "Get rid of Hadrian" is what convinces me immediately, because I had only bad experiences with Hadrian. But that doesn't say anything about the replacement, yet. And gcc / LLVM NG doesn't say anything either, if you're not familiar with that. I know there is *some* work going on in that area, but I have literally no idea about it.

So without some kind of description of what the goal looks like, we can't make a judgement of whether we actually want the replacement. And without even a rough plan or outline of steps required, I certainly can't judge where I can help.
