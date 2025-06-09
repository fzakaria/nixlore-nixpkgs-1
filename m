From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwmenu: init at 0.2.0
Date: Mon, 09 Jun 2025 22:19:28 +0000
Message-ID: <412301.c2957164167@nixpkgs.nixlore.dev>
In-Reply-To: <412301@nixpkgs.nixlore.dev>
References: <412301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412301#issuecomment-2957164167
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to package it, @VuiMuich!

> Also was thinking about a home-manager and/or NixOS module, but I haven't dipped my toes into that realm yet, so I haven't no idea how quick I could attend to this.

A NixOS module sounds like a good way to spare users from manually enabling `iwd` and setting it up as the wireless backend for the network manager in use.
Configuration for `iwmenu` and `bzmenu` is currently limited to flags, but support for configuration files is planned after I'm done with `pwmenu`. Might be best to wait until that's available before adding this part.

> awesome! @e-tho writes such awesome launcher based software! 🚀

@aanderse, much appreciated!
