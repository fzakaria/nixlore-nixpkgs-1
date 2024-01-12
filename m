From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_usb, nixos/pam-usb: drop
Date: Fri, 12 Jan 2024 18:54:40 +0000
Message-ID: <264369.c1889797177@nixpkgs.nixlore.dev>
In-Reply-To: <264369@nixpkgs.nixlore.dev>
References: <264369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264369#issuecomment-1889797177
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think my fork is the most current one. However, it has several open issues and crappy code style in parts since I mainly do it for myself. Pretty certain there are multiple errors in memory handling too.
> 
> That others also still use and enjoy it is more a sideeffect then intention :D But it works quite fine except in very exotic configurations.
> 
> I would totally be up for helping with keeping it in. However, it would also be nice if somebody could find the time to help with the open issues. Also it should be made clear in the package description that this is kinda a experimental work-in-progress and MAY require hunting down issues together with me / maintainers.
> 
> My main problem is time: I got a 40h main job, a private business on the side, family, private projects like AmiFox (Chrome for Amiga computers) and then there is still the open source stuff 😆

I think in that case, we should probably still drop it because it would still take you some time, if we get this re-introduced by a strongly motivated person, new things can happen (?).
