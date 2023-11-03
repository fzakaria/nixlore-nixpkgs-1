From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jami (QT): GLib-GIO-ERROR - No GSettings schemas
Date: Fri, 03 Nov 2023 23:53:34 +0000
Message-ID: <263383.c1793249584@nixpkgs.nixlore.dev>
In-Reply-To: <263383@nixpkgs.nixlore.dev>
References: <263383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263383#issuecomment-1793249584
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce the problem on GNOME. Not sure how I can test it.

`env -i HOME="$HOME" DISPLAY="$DISPLAY" WAYLAND_DISPLAY="$WAYLAND_DISPLAY" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" QT_QPA_PLATFORM=xcb ./result/bin/jami ` to get rid of gtk impurities in the env

@jakimfett you can fix by wrapping with the gtk wrapper, see the qt app example https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/#ssec-gnome-common-issues-double-wrapped
