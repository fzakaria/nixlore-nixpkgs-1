From: "joshspicer" <joshspicer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KDE Connect Incompatible Version
Date: Wed, 18 Sep 2024 00:23:59 +0000
Message-ID: <293184.c2357246995@nixpkgs.nixlore.dev>
In-Reply-To: <293184@nixpkgs.nixlore.dev>
References: <293184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293184#issuecomment-2357246995
X-GitHub-Login: joshspicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I had (for whatever reason, don't remember) `kdeconnect` listened under system packages [in my config](https://github.com/joshspicer/nixos-config/blob/7741523f5530345a021144565b6e589873cbc118/hosts/framework/configuration.nix#L165) that was causing this to occur.  Removing that package got rid of the error
