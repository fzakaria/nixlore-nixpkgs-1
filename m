From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: shogun
Date: Wed, 25 Jun 2025 16:03:41 +0000
Message-ID: <419311.c3005328432@nixpkgs.nixlore.dev>
In-Reply-To: <419311@nixpkgs.nixlore.dev>
References: <419311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419311#issuecomment-3005328432
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shogun is basically unmaintained upstream. I believe we are the only ones keeping it alive (other distros have dropped it) since I keep a heavily patched derivation to do so.

I'll see if I can make it work again (but Death Stranding 2 is coming out :joy:). If not, we may consider it finally dropping it.

Removal already proposed in #142811.

-----


The other alternative may be to upgrade to latest snapshot in develop branch, but that's still two years ago.
