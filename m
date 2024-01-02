From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos/qbittorrent init
Date: Tue, 02 Jan 2024 10:07:23 +0000
Message-ID: <278239.rc1439303792@nixpkgs.nixlore.dev>
In-Reply-To: <278239.patch.26044dea5c62@nixpkgs.nixlore.dev>
References: <278239@nixpkgs.nixlore.dev> <278239.patch.26044dea5c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278239#discussion_r1439303792
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,150 @@
> [...]
> +            group = cfg.group;
> +            argument = "${conf}";
> +          };
> +        };
> +      };
> +      # following https://github.com/qbittorrent/qBittorrent/blob/master/dist/unix/systemd/qbittorrent-nox%40.service.in
> +      services.qbittorrent = {
> +        description = "qbittorrent BitTorrent client";

The qbittorrent-nox package already includes a systemd service, is it necessary to replicate it?
