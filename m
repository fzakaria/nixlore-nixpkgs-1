From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86-video-nouveau: unpin and update to fix missing function
Date: Wed, 01 Jan 2025 07:24:38 +0000
Message-ID: <368476.c2566887146@nixpkgs.nixlore.dev>
In-Reply-To: <368476@nixpkgs.nixlore.dev>
References: <368476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368476#issuecomment-2566887146
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:shrug: I just ran into a build failure when updating an old system that had `services.xserver.videoDrivers = [ "nouveau" ];`. It seems not needed anymore though?

https://wiki.nixos.org/wiki/NVIDIA#Nouveau
> Nouveau is enabled by default whenever graphics are enabled, and does not need any extra configuration.
