From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] passh: remove usage of pname
Date: Tue, 03 Jun 2025 05:42:05 +0000
Message-ID: <413279.rc2122761448@nixpkgs.nixlore.dev>
In-Reply-To: <413279.patch.c23d05cc867d@nixpkgs.nixlore.dev>
References: <413279@nixpkgs.nixlore.dev> <413279.patch.c23d05cc867d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413279#discussion_r2122761448
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passh/package.nix b/pkgs/by-name/pa/passh/package.nix
> @@ -17,15 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp ${finalAttrs.pname} $out/bin
> +    cp passh $out/bin
>    '';
>  
>    meta = with lib; {

Get rid of with lib;
