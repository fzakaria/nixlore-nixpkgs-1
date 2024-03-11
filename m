From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gamescope`: `bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`
Date: Mon, 11 Mar 2024 02:34:10 +0000
Message-ID: <293339.c1987521053@nixpkgs.nixlore.dev>
In-Reply-To: <293339@nixpkgs.nixlore.dev>
References: <293339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293339#issuecomment-1987521053
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried with `gamescope.enable` instead of `steam.gamescopeSession`?

The latter enables the former:
https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/programs/steam.nix#L128

What you could try is running `steam-gamescope` directly, as some of the args are slightly different from what you wrote above.
