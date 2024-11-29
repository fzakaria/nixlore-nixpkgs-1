From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-escpr: 1.7.20 -> 1.8.5
Date: Fri, 29 Nov 2024 23:19:10 +0000
Message-ID: <326489.rc1863988349@nixpkgs.nixlore.dev>
In-Reply-To: <326489.patch.2e3023cf4a03@nixpkgs.nixlore.dev>
References: <326489@nixpkgs.nixlore.dev> <326489.patch.2e3023cf4a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326489#discussion_r1863988349
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
> @@ -12,19 +13,28 @@ in stdenv.mkDerivation {
> [...]
> +    cd ${fullname}-${version}
> +
> +    runHook postUnpack
> +  '';
> +
>    meta = with lib; {
> -    homepage = "http://download.ebz.epson.net/dsc/search/01/search/";
> +    homepage = "https://download.ebz.epson.net/dsc/du/02/DriverDownloadInfo.do?LG2=EN&CN2=&DSCMI=156882&DSCCHK=031e5c220930be9458438571a1fdeedb7dfcb8a6";

this page is now unavailable, perhaps use a more generic page?
