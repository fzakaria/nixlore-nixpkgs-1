From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gruvbox-plus-icons: 5.5.0 -> 6.2.0
Date: Thu, 16 Jan 2025 22:50:58 +0000
Message-ID: <372925.rc1919339701@nixpkgs.nixlore.dev>
In-Reply-To: <372925.patch.36e6ae86fc1f@nixpkgs.nixlore.dev>
References: <372925@nixpkgs.nixlore.dev> <372925.patch.36e6ae86fc1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372925#discussion_r1919339701
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -7,6 +7,7 @@
>    gnome-icon-theme,
>    hicolor-icon-theme,
>    nix-update-script,
> +  folder-color ? "plasma", # Supported colors: black blue caramel citron firebrick gold green grey highland jade lavender lime olive orange pistachio plasma pumpkin purple red rust sapphire tomato violet white yellow

Nice, that's exactly what I was going to suggest. I think maybe eventually there could be a home-manager module as well for declaring the color, but this is great for immediate use.
