From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sile, sile.dev sile.doc sile.man on darwin since 0.15.6
Date: Thu, 05 Dec 2024 12:15:57 +0000
Message-ID: <361005.c2520158137@nixpkgs.nixlore.dev>
In-Reply-To: <361005@nixpkgs.nixlore.dev>
References: <361005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361005#issuecomment-2520158137
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how the ecosystem works necessarily, but if this is a problem the SILE derivation can be marked known-broken on Darwin for now. It should be [fixed in the next release](https://github.com/sile-typesetter/sile/issues/2189) but so far I've only confirmed the problem, not tracked it down or fixed it so I don't know when that will be. The fix will be in the next release, not v0.15.6 or v0.15.7 which are both affected by this.
