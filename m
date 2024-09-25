From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Wed, 25 Sep 2024 09:00:25 +0000
Message-ID: <336992.rc1774847086@nixpkgs.nixlore.dev>
In-Reply-To: <336992.rc1774030453@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.rc1774030453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1774847086
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18595,6 +18595,8 @@ with pkgs;
>  
>    openocd = callPackage ../development/embedded/openocd { };
>  
> +  openocd-esp32 = callPackage ../by-name/es/esp-idf/openocd-esp32.nix { };

exactly. But I'm open to alternatives, but I think it is more clear this way. I don't know if we have more precise guidelines on this topic.
