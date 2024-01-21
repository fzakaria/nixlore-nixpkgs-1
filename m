From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 21 Jan 2024 18:07:05 +0000
Message-ID: <277531.rc1461028283@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1451699333@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1451699333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1461028283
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

Update: This is not really applicable here as we're talking about a xdg-desktop-portal (which isn't run manually)
