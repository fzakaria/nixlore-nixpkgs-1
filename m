From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Wed, 24 Apr 2024 18:54:22 +0000
Message-ID: <306533.r2020682742@nixpkgs.nixlore.dev>
In-Reply-To: <306533@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#pullrequestreview-2020682742
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable to me, @ me when you want a review of the nixos module? If you'd like to merge the packaging change and do the module separately, that's also fine by me.

I assume you've found it already, but https://tailscale.com/kb/1118/custom-derp-servers has some orientation on how to run derper. It may also be worth linking to from the module docs?

Also worth noting that tailscale doesn't provide any support for running custom derp, unless you're paying enterprise kind of money. I'm not sure if that's worth mentioning in the nixos module or not, I can't tell how many people would use this and how many would try to file support tickets. I'm ok with it either way.
