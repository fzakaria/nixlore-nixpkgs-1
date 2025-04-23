From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 19:45:44 +0000
Message-ID: <401156.c2825352109@nixpkgs.nixlore.dev>
In-Reply-To: <401156@nixpkgs.nixlore.dev>
References: <401156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401156#issuecomment-2825352109
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silvanshade Good point, yes 1.8.2 makes it well primed to try this again! Sorry about that.

> I will try. Can you also verify if you get a chance, just to have an extra point of reference?

I guess 1.8.2 does have all your recent packages too. I can try also. I made some other windows fixes on nixpkgs `master` recently, so we should be well-positioned to try things again.

> Should I make a new PR adding this to the local patches for the time being?

Sure, or if FreeBSD is not building, I think you can disable building the oneTBB tests on that platform too and that will also suffice.
