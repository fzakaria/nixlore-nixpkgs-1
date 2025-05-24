From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] plasma5Packages.kinfocenter: fix with `--inherit-argv0`
Date: Sat, 24 May 2025 10:51:00 +0000
Message-ID: <410245.c2906768654@nixpkgs.nixlore.dev>
In-Reply-To: <410245@nixpkgs.nixlore.dev>
References: <410245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410245#issuecomment-2906768654
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess so, but generally, does anyone actually care? Are you running Plasma 5? Why?

I'm planning to do my migration to plasma 6 this summer (northern hemisphere), after my migration to 25.05 is completed.  A quick test some months ago showed that my configuration doesn't work without changes and my users will likely not find their way without careful adaption.  I assume plasma 5 is still supported this stable release.  `kinfocenter` being broken isn't a show stopper for me or my users, but slightly annoying nonetheless.
