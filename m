From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Fri, 29 Nov 2024 23:49:00 +0000
Message-ID: <359533.c2508738217@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2508738217
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it seems like it really _wants_ to run under Xwayland; when I tried to set `xwayland=false` in the `~/.var/app/us.zoom.Zoom/config/zoomus.conf` file (which you could do in earlier versions) it seemed to have trouble opening any windows.

I found that I had to kill Gnome's xwayland process to fix this.
Not sure why, but it had somehow got itself into a state where it couldn't actually display.
Also, I've noticed that stopping screen-sharing sometimes hangs Zoom, too.
