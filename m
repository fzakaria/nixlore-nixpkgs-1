From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.10.2 -> 0.11.0
Date: Thu, 25 Apr 2024 06:38:08 +0000
Message-ID: <305305.rc1578945577@nixpkgs.nixlore.dev>
In-Reply-To: <305305.rc1578535328@nixpkgs.nixlore.dev>
References: <305305@nixpkgs.nixlore.dev> <305305.rc1578535328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305305#discussion_r1578945577
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -121,10 +122,10 @@ let
>  
>    pinkIndexer = stdenv.mkDerivation rec {
>      pname = "pinkindexer";
> -    version = "5d4e016941eb2a9e50a10df96ded7ff1e2464503";
> +    version = "15caa21191e27e989b750b29566e4379bc5cd21a";
>      src = fetchurl {
>        url = "https://gitlab.desy.de/thomas.white/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";

Didn't know about this! Fixed in all places, not just here.
