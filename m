From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Tue, 06 Feb 2024 23:48:58 +0000
Message-ID: <279638.c1930963532@nixpkgs.nixlore.dev>
In-Reply-To: <279638@nixpkgs.nixlore.dev>
References: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638#issuecomment-1930963532
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

piegamesde was only the maintainer of the original extension package because they're the [default maintainer of automatically packaged extensions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix#L58). Manually packaged extensions go in [this list](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/manuallyPackaged.nix) and generally have a maintainer attribute set.
