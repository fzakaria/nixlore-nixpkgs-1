From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: x11-fonts gunzip: cannot execute: required file not found
Date: Thu, 14 Nov 2024 04:03:19 +0000
Message-ID: <355634.c2475367361@nixpkgs.nixlore.dev>
In-Reply-To: <355634@nixpkgs.nixlore.dev>
References: <355634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355634#issuecomment-2475367361
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant lines that this comes from are likely [here.](https://github.com/NixOS/nixpkgs/blob/614358b87aaf1c420887c214ced176070f180830/nixos/modules/config/fonts/fontdir.nix#L6-L18) For the moment, you could set `fonts.fontDir.decompressFonts = false` to avoid the gunzip happening in the first place.
