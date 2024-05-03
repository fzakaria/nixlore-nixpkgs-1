From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: move out of xserver
Date: Fri, 03 May 2024 15:03:30 +0000
Message-ID: <304902.c2093202346@nixpkgs.nixlore.dev>
In-Reply-To: <304902@nixpkgs.nixlore.dev>
References: <304902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304902#issuecomment-2093202346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving the legacy stuff to xserver specific module would be cleaner.

Having the options split between multiple areas is not really cleaner instead of having it all together for libinput.

> Also, I am not even sure if the X11 configs are used on X11 at all. At least on GNOME

Gnome is strange and using Wayland, so it is not using them, I remember that it at least worked on Plasma5 a while ago.
