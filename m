From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Tue, 06 Feb 2024 07:55:21 +0000
Message-ID: <279716.rc1479350634@nixpkgs.nixlore.dev>
In-Reply-To: <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev> <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#discussion_r1479350634
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,141 @@
> [...]
> +            description = lib.mdDoc ''
> +              Whether to open the firewall for the ports in
> +              {option}`services.qbittorrent-nox.torrenting.port`.
> +            '';
> +          };
> +        };
> +
> +        dataDir = mkOption {

is a dataDir true here for qbit, profiles seems to be the way it manages itself, a profilesdir commandline option is available.
