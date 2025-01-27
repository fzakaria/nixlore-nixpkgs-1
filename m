From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqglviewer: fix on darwin + add to qt6Packages
Date: Mon, 27 Jan 2025 15:22:38 +0000
Message-ID: <348549.rc1930708591@nixpkgs.nixlore.dev>
In-Reply-To: <348549.rc1930688298@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev> <348549.rc1930688298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549#discussion_r1930708591
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqglviewer/default.nix b/pkgs/development/libraries/libqglviewer/default.nix
> @@ -1,28 +1,38 @@
> [...]
>    postPatch = ''
>      cd QGLViewer
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "C++ library based on Qt that eases the creation of OpenGL 3D viewers";
>      homepage = "http://libqglviewer.com";

Well, that and the ".ua" TLD :)
