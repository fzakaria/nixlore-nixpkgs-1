From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Thu, 11 Apr 2024 22:45:35 +0000
Message-ID: <303225.c2050676018@nixpkgs.nixlore.dev>
In-Reply-To: <303225@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#issuecomment-2050676018
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> XDG Terminal Execution is a Spec proposal, while xdg-terminal-exec is a reference implementation of that spec. So what are we enabling? The spec? The reference implementation? The proposal? The configration is afaik part of the spec, so are the options for the utility? For the spec? For any xdg terminal execution utilty implementing the spec?
> 
> There are as far as I know no alternative implementations of the spec, but i think it would still make sense to add a package option.

Thanks for pointing out this!

Actually, there's other implementation of it like https://gitlab.com/OroWith2Os/xdg-terminal-exec and https://codeberg.org/mkhl/xdg-terminal-exec , found in https://gitlab.gnome.org/GNOME/glib/-/issues/338

I would be absolutely glad to add the package option in case that if someone someday needs to use other implementation.

To be more clear, would you like to change `pkgs.xdg-terminal-exec` 's description here https://github.com/NixOS/nixpkgs/blob/ac025b8bbb3182b595912516e82fb40fc26c6b29/pkgs/by-name/xd/xdg-terminal-exec/package.nix#L32 to like
> A reference implementation of the proposal for XDG terminal execution utility.
