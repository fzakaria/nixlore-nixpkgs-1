From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.10.2 -> 0.11.0
Date: Wed, 24 Apr 2024 21:22:27 +0000
Message-ID: <305305.rc1578535328@nixpkgs.nixlore.dev>
In-Reply-To: <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
References: <305305@nixpkgs.nixlore.dev> <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305305#discussion_r1578535328
X-GitHub-Login: AndersonTorres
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

inline `pname`

#277994
