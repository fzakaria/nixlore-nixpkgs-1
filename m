From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sat, 01 Feb 2025 21:22:53 +0000
Message-ID: <374944.rc1938348059@nixpkgs.nixlore.dev>
In-Reply-To: <374944.rc1938347631@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev> <374944.rc1938347631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1938348059
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -4,96 +4,102 @@
> [...]
> +
> +  inherit (stdenvNoCC) hostPlatform;
>  
>    sources = {
>      x86_64-linux = fetchurl {
> -      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-x86_64.AppImage";
> -      hash = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
> +      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.7-build-250130nr6eorv84-x86_64.AppImage";

I wish they'd evict the build number and regularize the name across file formats too.
