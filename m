From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sat, 13 Jul 2024 14:31:20 +0000
Message-ID: <295107.rc1676834864@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1676834864
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -326,6 +326,12 @@ with pkgs;
>  
>    banana-accounting = callPackage ../applications/office/banana-accounting { };
>  
> +  basalt-monado = callPackage ../by-name/ba/basalt-monado/package.nix {
> +    tbb = tbb_2021_11;
> +    cereal = cereal_1_3_2;
> +    opencv = opencv.override{ enableGtk3 = true; };

I'm not certain, but I don't think this follows https://search.nixos.org/packages?show=nixfmt-rfc-style
