From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 04:11:35 +0000
Message-ID: <304942.rc1569919284@nixpkgs.nixlore.dev>
In-Reply-To: <304942.patch.78fddb998897@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.patch.78fddb998897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1569919284
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednafen/package.nix b/pkgs/by-name/me/mednafen/package.nix
> @@ -48,16 +54,21 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/share/doc
> -    mv Documentation $out/share/doc/mednafen
> +    mkdir -p $doc/share/doc
> +    mv Documentation $doc/share/doc/mednafen
>    '';
>  
> -  meta = with lib; {
> +  meta = {

Why the removal of `with lib;`?
