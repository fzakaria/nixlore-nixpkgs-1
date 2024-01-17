From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 17 Jan 2024 06:04:36 +0000
Message-ID: <277531.rc1454665587@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1451699333@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1451699333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1454665587
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    "-Dsd-bus-provider=libsystemd"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GermainZ/xdg-desktop-portal-termfilechooser";
> +    description = "xdg-desktop-portal backend for wlroots and the likes of ranger";
> +    maintainers = with maintainers; [ soispha ];
> +    platforms = platforms.linux;

There is no `/bin` directory (the main executable lands in `/libexec`). How would I specify this here?
