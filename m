From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client: B7-rc1 -> B7
Date: Thu, 06 Mar 2025 10:40:50 +0000
Message-ID: <387491.rc1983119381@nixpkgs.nixlore.dev>
In-Reply-To: <387491.rc1982907127@nixpkgs.nixlore.dev>
References: <387491@nixpkgs.nixlore.dev> <387491.rc1982907127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387491#discussion_r1983119381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
> @@ -132,7 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      mkdir -p $out/share/pixmaps
> -    ln -s ${desktopItem}/share/applications $out/share/

They have their own now https://github.com/gnif/LookingGlass/blob/B7/resources/looking-glass-client.desktop.in
