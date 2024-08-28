From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 28 Aug 2024 16:44:40 +0000
Message-ID: <337109.rc1735000268@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1734932287@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1734932287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1735000268
X-GitHub-Login: Redhawk18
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

Is it possible to add these docs to the nixos wiki? I have personally never used the manual and didn't even know these docs would be included in that.
