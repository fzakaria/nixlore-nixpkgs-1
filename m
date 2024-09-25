From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Wed, 25 Sep 2024 09:39:37 +0000
Message-ID: <344310.c2373579505@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2373579505
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @autra , are you able to paste some nixpkgs-review logs to see why so many packages are broken by this PR ?

Ah, I closed the console, silly me. But starting by fixing gdal is probably the way to go indeed :-)

I will add your patch and test again.

Btw, do you know why django depends on geos and gdal and if we can prevent this? This makes geos impact more packages that it needs to (for instance authentik has nothing to do with GIS).
