From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nat: Match iptables behavior with nftables, add externalIP check
Date: Wed, 24 Jul 2024 16:45:21 +0000
Message-ID: <277016.c2248472960@nixpkgs.nixlore.dev>
In-Reply-To: <277016@nixpkgs.nixlore.dev>
References: <277016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277016#issuecomment-2248472960
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in order to limit the scope, anything but number 1 should be its own PR later on and might need a whole different approach. I'll add a test for it and match the behavior.

What do you think of that for now? I don't want to scope creep this PR.

Ps: I think leaving per Interface forwarding to containers is probably the smarter idea yeah. NAT should do NAT things, not worry about arbitrary interfaces and stuff like that.
