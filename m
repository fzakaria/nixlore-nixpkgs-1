From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 15:48:31 +0000
Message-ID: <362949.c2526190289@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2526190289
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried Plasma, and cannot reproduce the issue there. I am assuming it is because KDE includes [kdePackages.kio](https://search.nixos.org/packages?channel=24.11&show=libsForQt5.kio&from=0&size=50&sort=relevance&type=packages&query=kio) by default.

Off KDE, it's just broken for me. I imagine if you have KDE installed but log into a GNOME session it would work, it does seem to just come down to the missing dependency. If I install KDE, the issue goes away under Hyprland.  Any desktop that doesn't install a kio (qt5 or qt6) seems to have this problem.
