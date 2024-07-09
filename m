From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 09 Jul 2024 01:40:24 +0000
Message-ID: <322970.c2216104908@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2216104908
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try zoom with native wayland, just add `xwayland=false` to `~/.config/zoomus.conf`. If that doesn't work(~~share screen broken in my plasma actually~~ Zoom will call `/usr/libexec/xdg-desktop-portal` when screenshare in wayland, so you can link the `xdg-desktop-portal` to this location), you can use web version as a workaround.
