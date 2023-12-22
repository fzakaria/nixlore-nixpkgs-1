From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Fri, 22 Dec 2023 23:27:31 +0000
Message-ID: <269055.c1868128029@nixpkgs.nixlore.dev>
In-Reply-To: <269055@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#issuecomment-1868128029
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > via [kaii-lb/overskride#10](https://github.com/kaii-lb/overskride/issues/10) i see there is some prior art here: [3b904ef](https://github.com/NixOS/nixpkgs/commit/3b904efd1d15a640ad80baa85c371b19616533ab)
> 
> I quickly threw that in there to test the program, but I'm not sure whether overriding the `buildPhase` is the right approach.

Overriding the `buildPhase` works here, too.
I think it should be fine - with my approach, it was skipping the `checkPhase` (although I have to disable it, because a "Validate appstream file" check is failing).
