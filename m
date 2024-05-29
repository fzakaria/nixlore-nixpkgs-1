From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 29 May 2024 00:55:13 +0000
Message-ID: <287923.rc1618040075@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1617999052@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1617999052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1618040075
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,200 @@
> [...]
> +    profileDir = mkOption {
> +      type = path;
> +      default = "/var/lib/qBittorrent/";
> +      description = "the path passed to qbittorrent via --profile.";
> +    };
> +
> +    openFirewall = mkOption {
> +      default = false;

that reason would be a lack of thinking on my behalf  :)))
