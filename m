From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Fri, 14 Feb 2025 04:18:25 +0000
Message-ID: <381375.rc1955533767@nixpkgs.nixlore.dev>
In-Reply-To: <381375.rc1954577242@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.rc1954577242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r1955533767
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dump1090-fa/package.nix b/pkgs/by-name/du/dump1090-fa/package.nix

I wanted to edit the first message explaining this as soon as the PR was ready (still a draft now).

However I think the original `dump1090` is abandoned, I believe that everybody nowadays uses the FlightAware's fork `dump1090-fa`. Notice that the so called `dump1090` in nixpkgs right now is actually the FlightAware's fork so it seemed cleaner to me renaming it.

I also considered using `services.dump1090` instead but since I don't believe that the service would work with the original package (that it's not in nixpkgs however) and to be coherent with the package I chose `services.dump1090-fa` at the end.

Honestly I don't very strong opinions about this, feel free to convince me that it's not worth the renaming.
