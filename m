From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Tue, 31 Dec 2024 08:08:19 +0000
Message-ID: <369415.rc1899974077@nixpkgs.nixlore.dev>
In-Reply-To: <369415.rc1899908021@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.rc1899908021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1899974077
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5919,6 +5919,8 @@ with pkgs;
>  
>    devpi-server = python3Packages.callPackage ../development/tools/devpi-server { };
>  
> +  dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });

Well, I get issue when using it with treefmt-nix, looking at it.
