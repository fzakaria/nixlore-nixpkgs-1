From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Sun, 11 Aug 2024 10:29:11 +0000
Message-ID: <333660.c2282710354@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2282710354
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The number of rebuilds is not as big to be "insanely huge" but it's still significant enough plus I feel some packages impacted are relatively important.

Yes, the version flip will definitely have to go to `staging` anyway, but I’m hoping we might be able to avoid keeping the old version around if we’re lucky. The review run is almost done and I’ll report back results when it finishes.

> I also noticed there is an override for turbogit in top-level. Not a problem but it seems relevant so just for the future reference:

Nice `knownVulnerabilities` list. We should probably just drop that package…
