From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Thu, 19 Oct 2023 21:48:40 +0000
Message-ID: <261745.rc1366174779@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1365851022@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1365851022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1366174779
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,55 @@
> [...]
> +        WEB_PORT = (toString cfg.port);
> +        DOWNLOAD_PATH = "%S/torrentstream";
> +        LISTEN_ADDR = cfg.address;
> +      };
> +    };
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.port ];
> +    };

done
