From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.ax-platform: rename from ax
Date: Wed, 31 Jul 2024 21:19:38 +0000
Message-ID: <330924.rc1699118950@nixpkgs.nixlore.dev>
In-Reply-To: <330924.rc1698546371@nixpkgs.nixlore.dev>
References: <330924@nixpkgs.nixlore.dev> <330924.rc1698546371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330924#discussion_r1699118950
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1088,7 +1088,7 @@ self: super: with self; {
>  
>    awswrangler = callPackage ../development/python-modules/awswrangler { };
>  
> -  ax = callPackage ../development/python-modules/ax { };
> +  ax-platform = callPackage ../development/python-modules/ax-platform { };

Sure, my only concern was that if ax package might as well use some visibility before that other packaging happens.
