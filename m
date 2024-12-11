From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Wed, 11 Dec 2024 11:32:53 +0000
Message-ID: <363390.c2535639009@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2535639009
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the last few version bumps but can only add that `xpraWithNvenc` was already broken before, no idea since when, no idea why.

I suppose one way to tackle this would be to `git bisect` the package build (or find historic build info from the build server) and see when things started going wrong.
