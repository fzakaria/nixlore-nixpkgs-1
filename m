From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.ghcup
Date: Tue, 09 Jul 2024 02:21:51 +0000
Message-ID: <316585.c2216274108@nixpkgs.nixlore.dev>
In-Reply-To: <316585@nixpkgs.nixlore.dev>
References: <316585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316585#issuecomment-2216274108
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe @maralorn had `ghcup` working within Nixpkgs at one point.  But I believe it was dropped because most people wouldn't have a use for getting `ghcup` from Nixpkgs.

Since ghcup isn't usable on NixOS, getting ghcup from Nixpkgs would only make sense for people who use Nix on other Linux distros.  Of course, since you're already using Nix, it is usually not too hard to just get GHC and other tools from Nix itself, rather than having to go through ghcup.

That said, it is always better to have more things compiling than less things, so if you (or anyone else) wants to fix this, I imagine we would accept a PR getting it working.
