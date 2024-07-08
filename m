From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Mon, 08 Jul 2024 21:03:54 +0000
Message-ID: <322970.c2215303055@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2215303055
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, broke for me too. With zoom you have to test it before _every_ important meeting that it works with screen sharing. Of course there is a customer that requires zoom, and it worked last week and now in the middle of the meeting your demo is ruined.

Not blaming anybody on nixpkgs, it's just zoom that is _really bad_...

For others who need to suffer with this broken proprietary tool, here's the last working commit: https://github.com/NixOS/nixpkgs/commit/06031e8a5d9d5293c725a50acf01242193635022

And here's how I patched my system flake to take this zoom: https://git.sr.ht/~pimeys/nixos/commit/c073763966074244258ae7434faafe29cb86094f

Good luck!
