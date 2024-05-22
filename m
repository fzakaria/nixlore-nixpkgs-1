From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `smplayer` and `vlc` do not run under GNOME Wayland
Date: Wed, 22 May 2024 15:15:51 +0000
Message-ID: <313695.c2125060159@nixpkgs.nixlore.dev>
In-Reply-To: <313695@nixpkgs.nixlore.dev>
References: <313695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313695#issuecomment-2125060159
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of VLC, have you tried to set `QT_QPA_PLATFORM=wayland`?

About smplayer, I will search about Wayland support OOTB.

P.S.: pcasaretto is maintaining the binary package for MacOS, not the Linux one.

P.S.:  From https://wiki.archlinux.org/title/VLC_media_player

> [vlc-git](https://aur.archlinux.org/packages/vlc-git/)AUR builds with Wayland support by default. Set the QT_QPA_PLATFORM=wayland [environment variable](https://wiki.archlinux.org/title/Environment_variable) to enable Wayland. See [Wayland#Qt](https://wiki.archlinux.org/title/Wayland#Qt) for more info.

>  Note that although the --enable-wayland build flag is used in the [vlc](https://archlinux.org/packages/?name=vlc) [PKGBUILD](https://wiki.archlinux.org/title/PKGBUILD) (which [currently uses VLC version 3.0](https://gitlab.archlinux.org/archlinux/packaging/packages/vlc/-/blob/main/PKGBUILD)), [Xwayland](https://wiki.archlinux.org/title/Xwayland) is used anyway, as Wayland support on VLC 3 is broken. Video output in VLC may be cropped or otherwise malformed unless [xorg-xwayland](https://archlinux.org/packages/?name=xorg-xwayland) is installed.
