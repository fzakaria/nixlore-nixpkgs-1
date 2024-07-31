From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.ax-platform: rename from ax
Date: Wed, 31 Jul 2024 14:03:01 +0000
Message-ID: <330924.rc1698569073@nixpkgs.nixlore.dev>
In-Reply-To: <330924.rc1698546371@nixpkgs.nixlore.dev>
References: <330924@nixpkgs.nixlore.dev> <330924.rc1698546371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330924#discussion_r1698569073
X-GitHub-Login: dotlambda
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

I don't think that's a good idea. What if we want to package ax in the future?
It's better to encounter an eval error now than use the wrong package in the future.
