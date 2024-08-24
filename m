From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-cmd
Date: Sat, 24 Aug 2024 02:34:04 +0000
Message-ID: <336904.c2308002432@nixpkgs.nixlore.dev>
In-Reply-To: <336904@nixpkgs.nixlore.dev>
References: <336904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336904#issuecomment-2308002432
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not your flake, that's just a `flake.nix` file (with apparently no outputs?)
The flake is the entire repo.

Also, we don't have a package called `nix-cmd` in nixpkgs, so this seems the wrong place to ask about this.
