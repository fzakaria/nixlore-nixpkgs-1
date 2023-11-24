From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portals.conf(5) not installed
Date: Fri, 24 Nov 2023 16:49:22 +0000
Message-ID: <269577.c1825913027@nixpkgs.nixlore.dev>
In-Reply-To: <269577@nixpkgs.nixlore.dev>
References: <269577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269577#issuecomment-1825913027
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked and `/nix/store/hgynmw3z684rcfk1418kdll49py8qkij-xdg-desktop-portal-1.18.1/share/man/man5/portals.conf.5.gz` is a valid path on my setup but it doesn't seem to symlink into `/run/current-system/sw/share/man/man5`.

`MANPATH=/nix/store/hgynmw3z684rcfk1418kdll49py8qkij-xdg-desktop-portal-1.18.1/share/man man portals.conf` works fine.

Calling `nix shell nixpkgs#xdg-desktop-portal` and then `man portals.conf` works too.
