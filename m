From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KDE Connect Incompatible Version
Date: Mon, 04 Mar 2024 08:42:45 +0000
Message-ID: <293184.c1976023244@nixpkgs.nixlore.dev>
In-Reply-To: <293184@nixpkgs.nixlore.dev>
References: <293184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293184#issuecomment-1976023244
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you remember to replace `libsForQt5.kdeconnect-kde` with `kdePackages.kdeconnect-kde` in your config? I'm 99.9% sure that would be the issue, as kdeconnect works for me with the latter option set.

I made an earlier (now deleted) comment suggesting something similar, but upon further investigation, shouldn't [this](https://github.com/NixOS/nixpkgs/blob/1536926ef5621b09bba54035ae2bb6d806d72ac8/nixos/modules/services/x11/desktop-managers/plasma6.nix#L274) set the correct package automatically? At least, assuming @scientiac enabled Plasma 6 via ```services.xserver.desktopManager.plasma6.enable = true```.
