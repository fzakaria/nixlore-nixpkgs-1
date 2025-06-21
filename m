From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: remove ld.gold override
Date: Sat, 21 Jun 2025 15:02:46 +0000
Message-ID: <418735.c2993624063@nixpkgs.nixlore.dev>
In-Reply-To: <418735@nixpkgs.nixlore.dev>
References: <418735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418735#issuecomment-2993624063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this will lead to a bad performance regression. I could imagine that building large Haskell packages like pandoc would be slower with ld.bfd, but this allows us to check and plan ahead.

pandoc:
- on haskell-updates: 19s
- this branch: 76s

So yes, this seems to be significantly slower.
