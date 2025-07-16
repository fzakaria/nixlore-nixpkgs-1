From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Wed, 16 Jul 2025 15:56:50 +0000
Message-ID: <424180.rc2210841124@nixpkgs.nixlore.dev>
In-Reply-To: <424180.patch.5a6da0e102b1@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev> <424180.patch.5a6da0e102b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#discussion_r2210841124
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical-mini/default.nix b/pkgs/development/libraries/agda/cubical-mini/default.nix
> @@ -8,13 +8,13 @@
>  
>  mkDerivation rec {
>    pname = "cubical-mini";
> -  version = "nightly-20241214";
> +  version = "0.5-unstable-2025-06-13";

Nice fix.
