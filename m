From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 02:24:34 +0000
Message-ID: <343185.rc1776217892@nixpkgs.nixlore.dev>
In-Reply-To: <343185.patch.05866ec145bd@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev> <343185.patch.05866ec145bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#discussion_r1776217892
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -1,48 +1,29 @@
> [...]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin CoreServices;
>  
>    meta = with lib; {
>      description = "Cross-platform build utility based on Lua";
>      homepage = "https://xmake.io";
>      license = licenses.asl20;
> -    platforms = lua.meta.platforms;
>      maintainers = with maintainers; [ rewine ];

@rennsax You can add yourself to maintainers if you want，I originally packaged xmake to build [mogan](https://github.com/NixOS/nixpkgs/issues/270803
), but the new version of mogan is more complicated, so I finally gave up

It would be good if there is an xmake user who maintains this package
