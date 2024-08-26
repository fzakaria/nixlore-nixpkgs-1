From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 05:41:04 +0000
Message-ID: <337109.rc1730694400@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1730426214@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1730426214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1730694400
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,108 @@
> [...]
> +      type = lib.types.str;
> +      default = "qbittorrent-nox";
> +      description = lib.mdDoc ''
> +        Group under which qBittorrent-nox runs.
> +      '';
> +    };
> +
> +    port = lib.mkOption {

Oops
