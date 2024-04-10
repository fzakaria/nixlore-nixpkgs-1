From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Wed, 10 Apr 2024 18:30:44 +0000
Message-ID: <298443.rc1559898722@nixpkgs.nixlore.dev>
In-Reply-To: <298443.rc1550993827@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.rc1550993827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1559898722
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/chocolate-doom/default.nix b/pkgs/games/doom-ports/chocolate-doom/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = {
> -    homepage = "http://chocolate-doom.org/";
> +    homepage = "https://www.chocolate-doom.org/wiki/index.php/Chocolate_Doom";

I'm not a fan a homepage link that redirects
