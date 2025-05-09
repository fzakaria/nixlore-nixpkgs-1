From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd_fonts.symbols_only: Font is not installed
Date: Fri, 09 May 2025 16:09:43 +0000
Message-ID: <405476.c2867112625@nixpkgs.nixlore.dev>
In-Reply-To: <405476@nixpkgs.nixlore.dev>
References: <405476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405476#issuecomment-2867112625
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yet this worked perfectly before...

There were numerous reasons that triggered us to switch to the `nerd-fonts` attribute set including each font individually, instead of the single package approach.

> Also noto fonts works perfectly.

You probably get the noto-fonts not thanks to that configuration, but rather:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/desktop-managers/cosmic.nix#L102-L106

Or (this:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/desktop-managers/plasma6.nix#L244-L247

And this:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/desktop-managers/plasma6.nix#L41-L44

) Or this:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/x11/desktop-managers/budgie.nix#L193-L196

Or this:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/x11/desktop-managers/deepin.nix#L75

Or (this:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/x11/desktop-managers/plasma5.nix#L132-L135

And this:

https://github.com/NixOS/nixpkgs/blob/34fe7674c57ec514470ac55f07e4e73d33c788eb/nixos/modules/services/x11/desktop-managers/plasma5.nix#L383-L386

)

I'm closing this issue as invalid.
