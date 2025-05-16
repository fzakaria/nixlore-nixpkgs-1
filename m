From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Fri, 16 May 2025 21:18:26 +0000
Message-ID: <407400.c2887694042@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#issuecomment-2887694042
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't reproduce here. What nixpkgs commit are you on?

Hmm, can't repro any more after another reboot either. Maybe it was just some KDE impurities from the previous build (nixos-unstable). Now everything seems fine with this PR + the mesa 25.1.0 one on top of master (db1c48226aa6b051e9abf284fa6bed1080e4e8b4). Even HDR in Firefox (Librewolf) is working without a hitch.
