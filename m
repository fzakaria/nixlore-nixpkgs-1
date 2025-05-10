From: "Krsnik" <Krsnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skidl: added missing dependency
Date: Sat, 10 May 2025 10:18:08 +0000
Message-ID: <405705.rc2083099139@nixpkgs.nixlore.dev>
In-Reply-To: <405705.rc2083082135@nixpkgs.nixlore.dev>
References: <405705@nixpkgs.nixlore.dev> <405705.rc2083082135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405705#discussion_r2083099139
X-GitHub-Login: Krsnik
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

Didn't know that.
I have updated my commit accordingly!
