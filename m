From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 23 Jul 2024 13:00:37 +0000
Message-ID: <322970.c2245185758@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2245185758
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried the `systemd.tmpfiles.rules` from [#322970 (comment)](https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2234036748) with the latest `v6.1.5.871` and I no longer get the pop-up, but screensharing results in nothing. Here's what I see in the logs:
>
> ```
> qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
> qt.scenegraph.general: Using sg animation driver
> qt.scenegraph.general: Animation Driver: using vsync: 16.68 ms
> qt.scenegraph.general: opengl texture atlas dimensions: 1024x1024
> qt.scenegraph.general: animation driver switched to timer mode
> qt.scenegraph.general: Using sg animation driver
> qt.scenegraph.general: animation driver switched to vsync mode
> ListModel2<T, Key>::getItemIndex(): key not exists!ListModel2<T, Key>::getItemIndex(): key not exists!
> ```
Which `xdk-desktop-portal` backend you use?
