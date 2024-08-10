From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird not minimizing to system tray
Date: Sat, 10 Aug 2024 03:47:28 +0000
Message-ID: <268383.c2278965037@nixpkgs.nixlore.dev>
In-Reply-To: <268383@nixpkgs.nixlore.dev>
References: <268383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268383#issuecomment-2278965037
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Very odd though because on my Arch system I use Wayland as well, but it works just fine. I suppose the betterbird AUR maintainer must've added a similar environment variable as a workaround.
> 
> We explicitly enable wayland for Mozilla applications, the AUR package probably does not.
> 
> https://github.com/NixOS/nixpkgs/blob/af3a3d81145a0eed6e6e690cfacf5b301aaa32db/pkgs/applications/networking/browsers/firefox/wrapper.nix#L326

I added this environment variable to a custom desktop entry via home-manager and it worked. I now have the system tray working in Wayland.

Thanks for your help.
