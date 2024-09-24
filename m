From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Tue, 24 Sep 2024 20:23:06 +0000
Message-ID: <336992.rc1774030453@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.d1969d3f6ea9@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.d1969d3f6ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1774030453
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18595,6 +18595,8 @@ with pkgs;
>  
>    openocd = callPackage ../development/embedded/openocd { };
>  
> +  openocd-esp32 = callPackage ../by-name/es/esp-idf/openocd-esp32.nix { };

If you want to expose these packages publicly, then they should go into their own folder like `by-name/op/openocd-esp32/packages.nix`. Then they will also be imported automatically.
