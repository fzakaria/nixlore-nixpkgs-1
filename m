From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.morecantile: 5.3.0 -> 5.4.2
Date: Sat, 21 Sep 2024 12:21:50 +0000
Message-ID: <343354.c2365167760@nixpkgs.nixlore.dev>
In-Reply-To: <343354@nixpkgs.nixlore.dev>
References: <343354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343354#issuecomment-2365167760
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mmhh this looks like an upstream bug, what do you think?

I think we can skip `test_tiles_when_tms_bounds_and_provided_bounds_cross_antimeridian` on darwin now and make a [report to upstream](https://github.com/developmentseed/morecantile/issues/156).
