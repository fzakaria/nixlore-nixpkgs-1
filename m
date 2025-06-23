From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perl540Packages.AppMusicChordPro
Date: Mon, 23 Jun 2025 16:24:51 +0000
Message-ID: <391371.c2997117471@nixpkgs.nixlore.dev>
In-Reply-To: <391371@nixpkgs.nixlore.dev>
References: <391371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391371#issuecomment-2997117471
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth I think this package is also missing some runtime dependencies.

This is the AUR PKGBUILD: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=chordpro-cli

I also created a Cli-only build now that works just fine: https://github.com/jzbor/nix-parcels/blob/master/packages/chordpro/default.nix
