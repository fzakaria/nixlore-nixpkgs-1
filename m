From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sat, 13 Jul 2024 13:52:05 +0000
Message-ID: <279789.c2226912042@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2226912042
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nazarewk  do you need any help? I would really like to see your work merged sooner. I have been using it for, like, two months or so, and it's working as expected. The only thing that irritates me is the time-consuming kernel rebuilds 😅

As for testing stuff, you probably don't even need a machine with a malfunctioning monitor: edid fields like the week/year of manufacturing or serial number can be changed (with a final checksum correction, edid-decode prints a valid value), and a modded file can be used as a test subject. But considering how many people replied to/referenced this PR, I doubt any serious problems will arise with the overall approach. This just needs a little cleanup from ` applyAtRuntime ` hack, and it's basically ready to be merged.
