From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:03:30 +0000
Message-ID: <303846.c2057509613@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2057509613
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pbek On a Legion Go, the most obvious signs that it's working are that the LED lights turn blue (the default PlayStation color) and both the top face buttons (Legion) and bottom face buttons (start+select) work.

Hm, did LEDs didn't do anything and the start and select buttons already did work without hhd in steam and games run by steam. 🤔

> 
> I don't know enough about the ROG Ally to give similar advice, but if you open your Steam controller settings and see a DualShock, that's a good sign it's working.

I can still see the XBOX 360 controller, like without hhd.

> 
> Are you on `unstable` or testing this PR specifically?

Unstable, I just added the `package.nix` of this PR to my config, and I am using it in the service.

https://github.com/pbek/nixcfg/blob/516955f501644e14c7d0486b5bd1e090b9915c33/flake.nix#L157-L169

I was interested in making use of the additional two front facing buttons of the ROG Ally and something like brightness control...
