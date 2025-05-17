From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Sat, 17 May 2025 06:51:33 +0000
Message-ID: <400046.c2888151123@nixpkgs.nixlore.dev>
In-Reply-To: <400046@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#issuecomment-2888151123
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon issue was a fluke. I added a substitute command line though that adjusts the version in the manpage, qt parameters and version flag file. 
A question i would have - though it is very unlikely for this package ... if someone was to report a bug in this, they would now see our version number which is consistent with the nix derivation they have installed but not with the upstream version since they never released `0.0.0.1-unstable-2025-09-10` ... what is the best practice for that? Should I leave the versions in the package alone or should they match the nix version and it be left for the user to find out what upstream version they are running? I have no preference for that - I am just learning :)
