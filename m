From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: move out of xserver
Date: Fri, 03 May 2024 12:30:57 +0000
Message-ID: <304902.c2092923845@nixpkgs.nixlore.dev>
In-Reply-To: <304902@nixpkgs.nixlore.dev>
References: <304902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304902#issuecomment-2092923845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would it be more a mess than interleaving bunch of old code? Moving the legacy stuff to xserver specific module would be cleaner. And the option names should probably reflect that the options are X server specific – it would be more explicit than hidden inside description.

Also, I am not even sure if the X11 configs are used on X11 at all. At least on GNOME, I believe the compositor controls libinput so I would not be surprised if the X11 files were ignored even on XServer.
