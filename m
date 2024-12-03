From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Tue, 03 Dec 2024 15:07:00 +0000
Message-ID: <361016.c2514829156@nixpkgs.nixlore.dev>
In-Reply-To: <361016@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#issuecomment-2514829156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer another PR since IPv6 support itself should be less controversial.

It is super controversial and should stay turned off.

> Since it wasn't mentioned in that PR, do you recall the reasoning behind disabling IPv6?

https://github.com/NixOS/nixpkgs/commit/bba808dbfa89c8d974b248f4bf3c7716312dc704

https://github.com/NixOS/nixpkgs/pull/258424

https://github.com/avahi/nss-mdns#:~:text=in%20such%20a%20situation%20causes%20long%20timeouts%20when%20resolving%20hosts

I don't think anything has changed about this, or has it? If not this should absolutely stay turned off otherwise most people will wait long timeouts for no reason.
