From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: 0.2.0 -> 0.4.0
Date: Sat, 19 Apr 2025 12:04:41 +0000
Message-ID: <391905.c2816677175@nixpkgs.nixlore.dev>
In-Reply-To: <391905@nixpkgs.nixlore.dev>
References: <391905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391905#issuecomment-2816677175
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to work thanks to https://github.com/muon-build/muon/issues/132#issuecomment-2785907261

I think merging would be fine since we now are in no way worse than before. I also tried to get checks to work adapting the checkPhase from the meson package but I ran into too many issues still to get that running.
