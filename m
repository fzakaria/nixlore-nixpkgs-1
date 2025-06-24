From: "Crescent617" <Crescent617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xdg: fails to lauch portals on niri wm
Date: Tue, 24 Jun 2025 18:16:15 +0000
Message-ID: <391489.c3001448999@nixpkgs.nixlore.dev>
In-Reply-To: <391489@nixpkgs.nixlore.dev>
References: <391489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391489#issuecomment-3001448999
X-GitHub-Login: Crescent617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > For some reason 10 minutes later it starts fine:
> > > ```
> > > Mar 20 02:05:59 pc systemd[1641]: Starting Portal service (GTK/GNOME implementation)...
> > > Mar 20 02:05:59 pc systemd[1641]: Started Portal service (GTK/GNOME implementation).
> > > ```
> > 
> > 
> > Same case... I just using ly and niri.
> 
> What happens when you start niri from another TTY using `niri-session`? I've seen this exact issue for people using Ly and LightDM.

`niri-session` works!
