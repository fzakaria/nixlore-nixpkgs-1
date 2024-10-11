From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seems that Sunshine is broken now
Date: Fri, 11 Oct 2024 13:41:37 +0000
Message-ID: <343479.c2407442590@nixpkgs.nixlore.dev>
In-Reply-To: <343479@nixpkgs.nixlore.dev>
References: <343479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343479#issuecomment-2407442590
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. It's sad to say, but I misled you. Unfortunately, this "solution" resulted in the stream starting time to time, depending on the session. Same with wayland gnome and hyprland, time to time.

I carried out testing, so to speak, and found out that the problem is in the newest kernel/Nvidia drivers, which are updated along with it, namely

`kernelPackages = pkgs.linuxPackages_latest;`

Removing it I got reliable streaming. I waited threw one default kernel update and three latest kernel updates to get sure that I won't make mistake in this time.
