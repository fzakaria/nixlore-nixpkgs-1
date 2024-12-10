From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: fix broken UI
Date: Tue, 10 Dec 2024 12:32:06 +0000
Message-ID: <363612.rc1878015125@nixpkgs.nixlore.dev>
In-Reply-To: <363612.patch.afa059a15ba2@nixpkgs.nixlore.dev>
References: <363612@nixpkgs.nixlore.dev> <363612.patch.afa059a15ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363612#discussion_r1878015125
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -21,7 +21,8 @@
>  , qtwebchannel
>  , qtwebengine
>  , qtx11extras
> -, withDbus ? stdenv.hostPlatform.isLinux
> +, jellyfin-web
> +, withDbus ? stdenv.isLinux

Please remove this edit. The above pattern is preferred.
