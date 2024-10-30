From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joypixels: 8.0.0 -> 9.0.0
Date: Wed, 30 Oct 2024 18:43:31 +0000
Message-ID: <349056.rc1823204309@nixpkgs.nixlore.dev>
In-Reply-To: <349056.patch.2610a20422b5@nixpkgs.nixlore.dev>
References: <349056@nixpkgs.nixlore.dev> <349056.patch.2610a20422b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349056#discussion_r1823204309
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -63,7 +63,7 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "joypixels";
> -  version = "8.0.0";
> +  version = "9.0.0";

You also need to update the hash below
