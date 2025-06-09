From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Mon, 09 Jun 2025 08:33:45 +0000
Message-ID: <360101.c2955075040@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-2955075040
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hoping this can be merged soon. Niri provides a [`niri-portals.conf`](https://github.com/YaLTeR/niri/blob/f918eabe6a144e78c62c3fc0cfa7fe32e4623e5a/resources/niri-portals.conf), which sets `xdg-desktop-portal-gnome` as the default portal and `xdg-desktop-portal-gtk` as the fallback (although the fallback GTK file picker doesn't work for some reason). Currently I'm suggesting NixOS niri users to just install Nautilus, as it doesn't require any additional portal configuration, but a fix in Nixpkgs would be desirable IMO. Also, even if `xdg-desktop-portal-gnome` isn't meant to be used outside of GNOME DE, it is the default in niri and is used for [screencasting](https://github.com/YaLTeR/niri/wiki/Screencasting) (FWIW the dev is a GNOME dev).
