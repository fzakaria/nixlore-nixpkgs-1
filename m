From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 27 Aug 2024 18:59:37 +0000
Message-ID: <287923.c2313298770@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2313298770
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fsnkty as I expected
> 
> @Redhawk18 why the rush?
> 
> Personally I use this module in my nix config and it works great, it may be a more complex PR and being not upstream it's probably not as plug and play as you would like but I don't see why the need for another PR but that's just my opinion
> 
> If you want to use nox with this module just override the pkg config to `qbittorrent-nox` which is also something that this PR by default should use if it's intended to use headless
> 
> @fsnkty if we want to contribute, can we submit patches in case here? Or should we make a PR to your branch?

I don't know if this would work with qbittorrent, this was just meant for the webui in this doc page here.
https://github.com/qbittorrent/qBittorrent/wiki/Running-qBittorrent-without-X-server-(WebUI-only,-systemd-service-set-up,-Ubuntu-15.04-or-newer)
