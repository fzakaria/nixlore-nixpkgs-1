From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: unstable-2024-01-02 -> 24.0.0
Date: Mon, 24 Jun 2024 11:36:43 +0000
Message-ID: <318203.rc1650882959@nixpkgs.nixlore.dev>
In-Reply-To: <318203.rc1650154875@nixpkgs.nixlore.dev>
References: <318203@nixpkgs.nixlore.dev> <318203.rc1650154875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318203#discussion_r1650882959
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5840,7 +5840,7 @@ with pkgs;
>  
>    monetdb = callPackage ../servers/sql/monetdb { };
>  
> -  monado = callPackage ../applications/graphics/monado {
> +  monado = callPackage ../by-name/mo/monado/package.nix {
>      inherit (gst_all_1) gstreamer gst-plugins-base;
>    };

This is here as the package function expects `gstreamer` `gst-plugins-base` as package arguments.
