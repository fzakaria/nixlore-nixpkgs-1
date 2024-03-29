From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: build gdk-pixbuf loader and thumbnailer
Date: Fri, 29 Mar 2024 17:44:01 +0000
Message-ID: <299988.rc1544727242@nixpkgs.nixlore.dev>
In-Reply-To: <299988.patch.319f05e7db9e@nixpkgs.nixlore.dev>
References: <299988@nixpkgs.nixlore.dev> <299988.patch.319f05e7db9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299988#discussion_r1544727242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
> @@ -8,15 +8,21 @@
> [...]
>  , asciidoc
>  , graphviz
>  , doxygen
>  , python3
>  }:
>  
> +let
> +  loadersPath = "${gdk-pixbuf.binaryDir}/jxl-loaders.cache";

Maybe also include the version number to make chance of conflict even lower but this looks good to me.
