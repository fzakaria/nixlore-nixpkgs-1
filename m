From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 29 May 2024 00:54:42 +0000
Message-ID: <287923.rc1618039768@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1617998588@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1617998588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1618039768
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,200 @@
> [...]
> +            )
> +        else
> +          mkKeyValueDefault { } sep k v;
> +  };
> +in
> +{
> +  options.services.qbittorrent = {
> +    enable = mkEnableOption "qbittorrent, BitTorrent client.";

lol thats kinda funny
