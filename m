From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Mon, 03 Jun 2024 17:55:11 +0000
Message-ID: <316396.c2145801622@nixpkgs.nixlore.dev>
In-Reply-To: <316396@nixpkgs.nixlore.dev>
References: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396#issuecomment-2145801622
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That doesn't look too good. Not super sure about how to go about fixing this.
> 
> The concrete error about not being able to do hardlinks between `/nix/store` and `/nix/store/.links` because they're on different fs (I don't assume they actually are, right?) could probably be worked around temporarily by adding this to the nix command `--option auto-optimise-store false` or changing nix.conf accordingly.

They are on the same drive, at least from the perspective of they're both on the same partition under the umbrella of bCache.
