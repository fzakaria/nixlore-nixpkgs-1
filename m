From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sun, 10 Aug 2025 14:16:45 +0000
Message-ID: <422342.c3172665575@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3172665575
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, what's the word on this? Would be nice to at least nominally make some progress on GHC version removal as announced for 25.05.
> 
> > Not yet. I haven’t yet confirmed that the actually fix the problem.
> 
> Would be nice if you could look into that. Ideally we can offer users a somewhat reasonable migration path… Maybe even crank up the GHC default version for `pkgsCross.ghcjs` if later version fix relevant problems.

I am sadly much overloaded currently as you might have noticed. I had worked on that ghcjs stuff on company time but we basically gave up because wasm seemed more promising. That’s why the js stuff hangs a bit in limbo and isn’t a priority anymore. I will try to look into it.
