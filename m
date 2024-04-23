From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: 1.2.2 -> 1.3.0
Date: Tue, 23 Apr 2024 22:44:44 +0000
Message-ID: <294275.c2073597599@nixpkgs.nixlore.dev>
In-Reply-To: <294275@nixpkgs.nixlore.dev>
References: <294275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294275#issuecomment-2073597599
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran them both with `env -i WAYLAND_DISPLAY=$WAYLAND_DISPLAY DISPLAY=$DISPLAY LOCALE_ARCHIVE=$LOCALE_ARCHIVE` (`-i` removes any environment variables, but some are still needed so i re-add them) to remove as much impurities as possible.

Are those two environment variables enough for you? When I try to run as such I get the following error:
```bash
$ env -i WAYLAND_DISPLAY=$WAYLAND_DISPLAY DISPLAY=$DISPLAY LOCALE_ARCHIVE=$LOCALE_ARCHIVE ./result/bin/minigalaxy
Authorization required, but no authorization protocol specified

Authorization required, but no authorization protocol specified


(.minigalaxy-wrapped:38780): Gtk-ERROR **: 00:30:46.211: Can't create a GtkStyleContext without a display connection
```
