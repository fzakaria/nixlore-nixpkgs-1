From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymc: fix hash mismatch
Date: Mon, 20 May 2024 09:36:03 +0000
Message-ID: <313089.c2120064559@nixpkgs.nixlore.dev>
In-Reply-To: <313089@nixpkgs.nixlore.dev>
References: <313089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313089#issuecomment-2120064559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the reason for the hash mismatch? Did the upstream tarball change? Do you still have that cached? Can you create a diff between old and new?

~~Might be an error on my side as building pymc from both this new branch and the current master gives the same derivation. I got trapped by local caching I guess.~~

EDIT: No, those yield to two different derivations. Maybe an upstream change I guess.
