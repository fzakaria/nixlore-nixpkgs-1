From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vharfbuzz: 0.2.0 -> 0.3.0
Date: Mon, 12 Feb 2024 23:01:11 +0000
Message-ID: <287007.r1876518765@nixpkgs.nixlore.dev>
In-Reply-To: <287007@nixpkgs.nixlore.dev>
References: <287007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287007#pullrequestreview-1876518765
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's no upstream changelog for this release.

It appears to bring in some API changes that break fontbakery. I see that there is already one existing unit test failure on master for fontbakery, but this change introduces a second one: `AttributeError: 'Vharfbuzz' object has no attribute 'ttfont'`

There might just be a corresponding fontbakery patch I can grab from upstream. I'll follow up.
