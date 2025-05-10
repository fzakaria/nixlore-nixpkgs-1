From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skidl: added missing dependency
Date: Sat, 10 May 2025 09:34:36 +0000
Message-ID: <405705.rc2083082135@nixpkgs.nixlore.dev>
In-Reply-To: <405705.patch.bed359953eef@nixpkgs.nixlore.dev>
References: <405705@nixpkgs.nixlore.dev> <405705.patch.bed359953eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405705#discussion_r2083082135
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -25,16 +25,17 @@ buildPythonPackage rec {
> [...]
>  
>    # Checks require availability of the kicad symbol libraries.
>    doCheck = false;
>    pythonImportsCheck = [ "skidl" ];
>  
>    meta = with lib; {
> -    description = "Module that extends Python with the ability to design electronic circuits";
> +    description = "SKiDL is a module that extends Python with the ability to design electronic circuits.";

No trailing dots in de description please, those are adding when rendering docs.
