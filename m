From: "weitzj" <weitzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerpipe: 1.2.7 -> 1.9.2
Date: Tue, 15 Jul 2025 12:48:58 +0000
Message-ID: <424067.c3073472343@nixpkgs.nixlore.dev>
In-Reply-To: <424067@nixpkgs.nixlore.dev>
References: <424067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424067#issuecomment-3073472343
X-GitHub-Login: weitzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715124858.ftztd1xgpDw1Mbe2EdFiVSI1iHiOasJVw2nI38GHW7s@z>

@mdaniels5757  thank you for letting me know.
I will Check out how this works.

also a side note: we have to dumb down this package here and use the build artifacts from GitHub directly as power pipe has changed their build structure and introduced a Makefile
With multiple targets
