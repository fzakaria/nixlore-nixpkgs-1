From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Wed, 10 Apr 2024 18:28:19 +0000
Message-ID: <298443.rc1559896411@nixpkgs.nixlore.dev>
In-Reply-To: <298443.rc1550996694@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.rc1550996694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1559896411
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
>      '';
>  
>      license = lib.licenses.gpl2Plus;
> -    homepage = "http://www.antigrain.com/";
> +    homepage = "https://agg.sourceforge.net/antigrain.com/index.html";

Removed index.html
