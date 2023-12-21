From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: add segrevert patch for wine 9.0-rc1-staging
Date: Thu, 21 Dec 2023 17:21:41 +0000
Message-ID: <274542.c1866676581@nixpkgs.nixlore.dev>
In-Reply-To: <274542@nixpkgs.nixlore.dev>
References: <274542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274542#issuecomment-1866676581
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > So, does it work right now? And, is there anything more I have to wait for, at this point in time?
> > 
> > 
> > Yes, this PR has made it to nixos-unstable now (see https://nixpk.gs/pr-tracker.html?pr=274542), so you should be able to update and have it work now
> > If it is still not working for seemingly unrelated reasons, please open a new issue and ping maintainers. Thanks!
> 
> I asked because I stumbled upon this one yesterday, hence gave it a try as well, however it seemed like the issue remained. I suppose the nixpkgs did not receive their update yet. As for now though, it does work. Thank you.

Oh yeah, I should have mentioned that disabling ESync made the game crash on launch on my system so try to run with a clean config if you want to know for sure if it's a packaging problem.
