From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xml-security-c: retired from Apache
Date: Thu, 08 Aug 2024 15:43:56 +0000
Message-ID: <333249.rc1709800254@nixpkgs.nixlore.dev>
In-Reply-To: <333249.patch.abb863c3ccd0@nixpkgs.nixlore.dev>
References: <333249@nixpkgs.nixlore.dev> <333249.patch.abb863c3ccd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333249#discussion_r1709800254
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xml-security-c/default.nix b/pkgs/development/libraries/xml-security-c/default.nix
> @@ -42,9 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>  
>    meta = {
> -    homepage = "https://santuario.apache.org/";
> +    homepage = "https://shibboleth.atlassian.net/wiki/spaces/DEV/pages/3726671873/Santuario";
>      description = "C++ Implementation of W3C security standards for XML";
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.asl20;

I don't think this was ever correct...
