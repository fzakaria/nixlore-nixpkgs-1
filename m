From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spatialite_tools: adopt package under geospatial team
Date: Mon, 10 Feb 2025 09:04:16 +0000
Message-ID: <379845.rc1948667283@nixpkgs.nixlore.dev>
In-Reply-To: <379845.patch.c59f85e660f3@nixpkgs.nixlore.dev>
References: <379845@nixpkgs.nixlore.dev> <379845.patch.c59f85e660f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379845#discussion_r1948667283
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1287,6 +1287,7 @@ mapAliases {
>    SPAdes = spades; # Added 2024-06-12
>    spark2014 = gnatprove; # Added 2024-02-25
>    spatialite_gui = throw "spatialite_gui has been renamed to spatialite-gui"; # Added 2025-01-12
> +  spatialite_tools = throw "spatialite_tools has been renamed to spatialite-tools"; # Added 2025-02-06

It's a general policy to use _ instead of -?
