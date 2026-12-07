From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Mon, 07 Dec 2026 17:01:09 +0000
Message-ID: <374361.c7489620708@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#issuecomment-7489620708
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'll also be off until the end of this month, so I'm afraid I won't have the time... I haven't tested modules in a while so I have to think about it some more and find a nice way to streamline it, since I'll be probably testing more of these in the future.
> 
> So, it took a bit longer. I guess [the main diode service](https://github.com/netboxlabs/diode/) needs to be packaged as well? That looks like a lot of work, as the service consist of different parts. I mean, the plugin is technically "working" (i.e. doesn't crash at first sight) but I haven't connected it to a diode service (as I currently don't have one running). I'll take a look if I have some spare time, but unfortunately I can't promise anything.

As long as we can test it with a diode service (running on debian, docker or whatever) and it's working, I think it's not a strict requirement to package diode for nix. Sure we cannot implement a nixos-test, but that is ok for now.

If you have the time and are willing to invest it I appreciate it, I currently cannot put any spare time into this one.
