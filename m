From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: init at 0.4.5
Date: Mon, 30 Sep 2024 08:01:57 +0000
Message-ID: <344666.c2382387920@nixpkgs.nixlore.dev>
In-Reply-To: <344666@nixpkgs.nixlore.dev>
References: <344666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344666#issuecomment-2382387920
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be willing to ask upstream to release to Hackage?  Nixpkgs (and other Linux distros) have an automatic system for pulling package updates from Hackage, but it of course doesn't work for packages not released to Hackage.

Also, if you add this package to this list in `pkgs/top-level/release-haskell.nix`, you'll get notified if it ever breaks because of a Hackage bump.
