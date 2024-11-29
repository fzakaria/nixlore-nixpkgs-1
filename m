From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 29 Nov 2024 07:11:48 +0000
Message-ID: <309327.c2507213425@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2507213425
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Petingoso, in the PR description you say
> 
> > "It is able to launch game instances if the user overrides celesteWrapper, at least steam-run is known to be working."
> 
> Can you elaborate on what you mean by that? I haven't been able to find any other references to "celesteWrapper", though I am quite new to Olympus/Everest.

Olympus has the option to launch Celeste from the app (as opposed to going to steam to launch). Issue is it does not work properly as Celeste needs a few things to run.
Using the celesteWrapper override we can use steam-run to run Celeste and properly launch.
If you launch from steam there's no problem otherwise if you launch from the app you can add the package and just override with steam-run or something else.
