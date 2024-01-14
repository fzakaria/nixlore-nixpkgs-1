From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 14 Jan 2024 10:07:17 +0000
Message-ID: <277531.rc1451699333@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1451699333
X-GitHub-Login: AndersonTorres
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

Add mainProgram too
