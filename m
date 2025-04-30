From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: set default location service to beaconDB
Date: Wed, 30 Apr 2025 18:13:06 +0000
Message-ID: <391845.c2842887434@nixpkgs.nixlore.dev>
In-Reply-To: <391845@nixpkgs.nixlore.dev>
References: <391845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391845#issuecomment-2842887434
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there reasons we should not merge yet? It looks like a winner to me, but I don't feel like I have the decision-making authority to just push the button.

Mozilla is deprecated and the change in nixpkgs itself is trivial. The only concern that comes to mind is trust: Do we want to trust BeaconDB? I'll shoot a message in the security discussions matrix room to see if anyone has concerns - if not, then this is probably good to go.
