From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: 2.6.9 -> 2.7.3
Date: Thu, 25 Apr 2024 22:23:55 +0000
Message-ID: <306856.rc1580201237@nixpkgs.nixlore.dev>
In-Reply-To: <306856.patch.e2c580d111fb@nixpkgs.nixlore.dev>
References: <306856@nixpkgs.nixlore.dev> <306856.patch.e2c580d111fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306856#discussion_r1580201237
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
> @@ -13,13 +13,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "enchant";
> -  version = "2.6.9";
> +  version = "2.7.1";
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchurl {

Since the project switched to Vala and the tarballs now contain ton of generated C, I wonder, from supply chain security perspective, if we should continue using the tarballs.
