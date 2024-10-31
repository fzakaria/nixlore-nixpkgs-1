From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] u3-tool: 0.3 -> 1.0
Date: Thu, 31 Oct 2024 21:08:56 +0000
Message-ID: <351980.rc1825166179@nixpkgs.nixlore.dev>
In-Reply-To: <351980.patch.7496b4ce2e63@nixpkgs.nixlore.dev>
References: <351980@nixpkgs.nixlore.dev> <351980.patch.7496b4ce2e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351980#discussion_r1825166179
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u3/u3-tool/package.nix b/pkgs/by-name/u3/u3-tool/package.nix
> @@ -1,16 +1,17 @@
> [...]
> +  version = "1.0";
>  
>    enableParallelBuilding = true;
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
> +    url = "mirror://sourceforge/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
>      sha256 = "1p9c9kibd1pdbdfa0nd0i3n7bvzi3xg0chm38jg3xfl8gsn0390f";

All mirrors return 404 for this URL
