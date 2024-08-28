From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 16:55:17 +0000
Message-ID: <337109.rc1735014565@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1734932287@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1734932287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1735014565
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.md b/nixos/modules/services/torrent/qbittorrent-nox.md
> @@ -0,0 +1,20 @@
> [...]
> +  enable = true;
> +
> +  # This directory is where application info is saved.
> +  dataDir = "path/to/share"
> +
> +  user = "root";
> +  openFirewall = true;
> +};

Without this basic information your module is not beginner friendly. Number one complaint about NixOS is the lack of documentation, and I'd like this to change.
You can add a wiki page later, if you want add something more abount your module, but I don't think that would be necessary.
