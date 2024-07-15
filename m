From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilog: rename to actual name iverilog
Date: Mon, 15 Jul 2024 08:11:52 +0000
Message-ID: <326966.rc1677455351@nixpkgs.nixlore.dev>
In-Reply-To: <326966.patch.61f0a17d3c74@nixpkgs.nixlore.dev>
References: <326966@nixpkgs.nixlore.dev> <326966.patch.61f0a17d3c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326966#discussion_r1677455351
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13917,8 +13917,6 @@ with pkgs;
>  
>    verilator = callPackage ../applications/science/electronics/verilator { };
>  
> -  verilog = callPackage ../applications/science/electronics/verilog { };

Please add an alias in top-level/aliases.nix
