From: "drew-dirac" <drew-dirac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgal: 5.6.2 -> 6.0.1
Date: Fri, 14 Feb 2025 15:35:02 +0000
Message-ID: <381225.c2659645262@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225#issuecomment-2659645262
X-GitHub-Login: drew-dirac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that cgal 5.6.x is not yet EoL, should we keep cgal_5? (It looks like OpenSCAD stable release would still benefit from it, for example)

@7c6f434c Apologies, this is my first contribution and I am still somewhat new to Nix. How would I go about also keeping cgal_5 available, should it be two versions under a package set or just a different package name? Maybe it makes sense to just create a new cgal_6 package and leave cgal at version 5?

I will also test the openscad/kikit packages.
