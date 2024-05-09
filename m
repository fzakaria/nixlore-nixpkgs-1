From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Thu, 09 May 2024 15:26:52 +0000
Message-ID: <295107.rc1595605208@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1594282939@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1594282939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1595605208
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -438,6 +438,12 @@ with pkgs;
> [...]
>    catppuccin-plymouth = callPackage ../data/themes/catppuccin-plymouth { };
>  
> +  basalt-monado = callPackage ../by-name/ba/basalt-monado/package.nix {
> +    tbb = tbb_2021_11;
> +    cereal = cereal_1_3_2;
> +    opencv = opencv.override{ enableGtk3 = true; };
> +  };
> +

Fair enough.
