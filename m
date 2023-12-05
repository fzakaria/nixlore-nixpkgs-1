From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 21:14:29 +0000
Message-ID: <270294.c1841622224@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841622224
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > become a user later
> 
> Not sure actually what you mean here.

Start out with `pkgs.builders.nixos` at first, then enable `programs.ccache`: https://github.com/NixOS/nixpkgs/blob/b1cea2ed0389442182814dc197aeb72986b5e362/nixos/modules/programs/ccache.nix#L54-L55

And now you get an error that `nixpkgs.overlays` is read-only and are forced to stop using `pkgs.builders.nixos`.
