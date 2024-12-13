From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Fri, 13 Dec 2024 13:45:06 +0000
Message-ID: <363390.c2541497788@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2541497788
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did the last few version bumps but can only add that `xpraWithNvenc` was already broken before, no idea since when, no idea why.
> 
> I suppose one way to tackle this would be to `git bisect` the package build (or find historic build info from the build server) and see when things started going wrong.

I didn't know that. I do not understand why the version was bumped if the package is broken, and why it is not marked as such. The reasons it is broken for make no sense, as I replaced ./ in setup.py with $src, but that still didn't work (it said files didn't exist, gave me the path, and I easily catted the path). The package should probably be deleted if it has been broken for so long, or it should be marked as broken. I have no idea why the package has three maintainers and none of them have fixed it. Unfortunate :(
