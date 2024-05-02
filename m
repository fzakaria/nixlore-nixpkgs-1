From: "tstack" <tstack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.11.2 -> 0.12.1
Date: Thu, 02 May 2024 20:51:51 +0000
Message-ID: <304752.c2091533654@nixpkgs.nixlore.dev>
In-Reply-To: <304752@nixpkgs.nixlore.dev>
References: <304752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304752#issuecomment-2091533654
X-GitHub-Login: tstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue is that a dependency on tzdata needs to be added and a patch done to make the date library in lnav look in the right place.  @soenkeliebau  has done that part here:

https://github.com/soenkeliebau/nixpkgs/blob/lnav_0.12.2/pkgs/tools/misc/lnav/default.nix
