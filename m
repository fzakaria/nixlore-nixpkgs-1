From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove hardcoded /build
Date: Sat, 03 Aug 2024 11:14:19 +0000
Message-ID: <331855.rc1702703762@nixpkgs.nixlore.dev>
In-Reply-To: <331855.patch.211b0f55b63e@nixpkgs.nixlore.dev>
References: <331855@nixpkgs.nixlore.dev> <331855.patch.211b0f55b63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331855#discussion_r1702703762
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/jellycon/default.nix b/pkgs/applications/video/kodi/addons/jellycon/default.nix
> @@ -29,7 +29,7 @@ buildKodiAddon rec {
>    '';
>  
>    postInstall = ''
> -    mv /build/source/addon.xml $out${addonDir}/${namespace}/
> +    cp -v addon.xml $out${addonDir}/$namespace/

`install`?
