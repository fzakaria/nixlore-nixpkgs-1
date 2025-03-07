From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.facetimehd: 0.6.8.2 -> 0.6.13
Date: Fri, 07 Mar 2025 18:24:56 +0000
Message-ID: <387019.c2707116100@nixpkgs.nixlore.dev>
In-Reply-To: <387019@nixpkgs.nixlore.dev>
References: <387019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387019#issuecomment-2707116100
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @71rd does `facetimehd-firmware` also require an update or not?

I currently can not test the pr myself, but i really dont think so.

The [driver documentation](https://github.com/patjak/facetimehd/wiki) also explicitly says
> Only firmware version 1.43 is known to work with the driver. Newer versions might also work but 1.43 is highly recommended.

And version 1.43 has been the packaged firmware version for a while
https://github.com/NixOS/nixpkgs/blame/d95b40ed108f0244313e89cbc5b6a39e1c58aa8c/pkgs/by-name/fa/facetimehd-firmware/package.nix#L12
