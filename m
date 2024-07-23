From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Tue, 23 Jul 2024 15:47:10 +0000
Message-ID: <323397.c2245610907@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#issuecomment-2245610907
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant to make a note of this in the PR. I think this is an issue for other applications as well and depends on the window manager you use. 

I needed this in my configuration.nix for Hyprland at least, not sure if my machine w/ Gnome needed any tweaking at all.
```
# Plex needs this to login/click on links.
xdg.portal = {
   enable = true;
   extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
   xdgOpenUsePortal = true;
 };
```
