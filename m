From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 98.2.365 -> 99.0.377
Date: Tue, 31 Dec 2024 19:06:19 +0000
Message-ID: <369313.c2566664464@nixpkgs.nixlore.dev>
In-Reply-To: <369313@nixpkgs.nixlore.dev>
References: <369313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369313#issuecomment-2566664464
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @lucasew , can you have a look at why `nixpkgs-review` reports completely unrelated build failures (and successes) for you? `the-powder-toy` is a leaf package.
> 
> Can ZFS cause this?

I would say: unlikely.

> Trying to run in another machine to see if I can reproduce.
> 
> Both are running the nixpkgs-review from the nixpkgs flake.
> 
> https://github.com/lucasew/nixcfg/actions/runs/12561592809

At least in the past `nixpkgs-review` stored quite a bit of state in `~/.cache/nixpkgs-review`. I wonder if your setup somehow manages to use the same cache dir for different parallel reviews.
