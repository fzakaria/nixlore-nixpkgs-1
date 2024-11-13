From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-mapnik: mark broken
Date: Wed, 13 Nov 2024 23:16:07 +0000
Message-ID: <355713.c2475017443@nixpkgs.nixlore.dev>
In-Reply-To: <355713@nixpkgs.nixlore.dev>
References: <355713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355713#issuecomment-2475017443
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo I agree the sensible thing to do is to `mark broken`. But unfortunately, many people at nixpkgs force contributors to fix packages which they don't understand or have context of. I think, reporting a false positive build dependency as broken should have a low barrier, and contributors should not be forced into fixing things that do not concern them. And this should not be frowned upon.

I actually wanted to remove all these unmaintained packages. Either someone steps up to maintain, or these packages should be made inactive (since they are broken).
