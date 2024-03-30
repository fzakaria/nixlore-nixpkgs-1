From: "tcarrio" <tcarrio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Sat, 30 Mar 2024 03:22:20 +0000
Message-ID: <292641.c2027894884@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2027894884
X-GitHub-Login: tcarrio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably can't be lazy and just package prebuilt AppImage because AFAIK museum host is configured build-time.

Is this solely in relation to the `museum` backend, or the client too? I ended up building [the Ente Photos Desktop client from the AppImage](https://github.com/tcarrio/nix-config/blob/2c43af72954603e93d42dfe5f48f396f6f9867f1/pkgs/ente.nix) since I'm newer to nixpkgs packaging and just need the app to run to start restoring my Google Takeout. Undoubtedly it's better to go with a _from source_ approach, in general.

I see it coming down to how willing _the maintainer_ is to upkeep parity with pure Nix expressions vs a simpler AppImage wrapper approach. If someone wants to offer that up, sure- but I'll probably just use my AppImage version until then.

On the chance people would like an AppImage based version, and have interest in that being made available for the desktop client itself, :+1: this post. If enough people are interested I may contribute that up here.
