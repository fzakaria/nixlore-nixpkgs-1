From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 16:54:51 +0000
Message-ID: <337109.rc1735013875@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1734919165@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1734919165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1735013875
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.md b/nixos/modules/services/torrent/qbittorrent-nox.md
> @@ -0,0 +1,20 @@
> +# qBittorrent-nox {#module-services-torrent-qbittorrent-nox}
> +
> +qBittorrent-nox is available as a standalone package as `qbittorrent-nox`, it can be installed to test the program before setting up the service.
> +
> +## Configuration {#module-services-torrent-qbittorrent-nox-configuration}
> +
> +Options can be decleared like the following. Check the documentation for more options.

You can add a link to https://search.nixos.org/options?query=services.qbittorrent-nox
Or try adding this, not sure if it will work:
`[services.qbittorrent-nix](#opt-services.qbittorrent-nix.enable)`.
