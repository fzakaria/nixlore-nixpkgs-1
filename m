From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 18:37:56 +0000
Message-ID: <368404.c2563942195@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563942195
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are we in that much of a rush here? This is a quite a large, popular, and a bit complicated package. I think it'd be ok for us to take some time to clean things up a bit and make sure we land this in a good state -- it's only been 9 hours since this was originally submitted after all
> 
> Since this package is pretty hyped due to the private beta phase and the recent 1.0 public release, lots of people are eager to test this out. Just look at all those emoji reactions. 🚀 IMHO it makes sense to have an acceptable expression in unstable ASAP and fix minor issues later.

Agreed, but I would also think it a good idea to mark the expression as unfinished and prevent it from going into the next stable release until it's polished up and battle-tested, assuming that's possible.
