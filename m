From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spatialite_tools: adopt package under geospatial team
Date: Mon, 10 Feb 2025 09:52:45 +0000
Message-ID: <379845.rc1948743420@nixpkgs.nixlore.dev>
In-Reply-To: <379845.rc1948667283@nixpkgs.nixlore.dev>
References: <379845@nixpkgs.nixlore.dev> <379845.rc1948667283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379845#discussion_r1948743420
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1287,6 +1287,7 @@ mapAliases {
>    SPAdes = spades; # Added 2024-06-12
>    spark2014 = gnatprove; # Added 2024-02-25
>    spatialite_gui = throw "spatialite_gui has been renamed to spatialite-gui"; # Added 2025-01-12
> +  spatialite_tools = throw "spatialite_tools has been renamed to spatialite-tools"; # Added 2025-02-06

I found only https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming:
> Hyphenated names should not be converted to [snake case](https://en.wikipedia.org/wiki/Snake_case) or [camel case](https://en.wikipedia.org/wiki/Camel_case). This was done historically, but is not necessary any more. [The Nix language allows dashes in identifiers since 2012](https://github.com/NixOS/nix/commit/95c74eae269b2b9e4bc514581b5caa1d80b54acc).
