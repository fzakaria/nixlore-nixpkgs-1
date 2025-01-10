From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: make linking against gd a choosable option.
Date: Fri, 10 Jan 2025 17:10:48 +0000
Message-ID: <372698.rc1910677662@nixpkgs.nixlore.dev>
In-Reply-To: <372698.rc1910673506@nixpkgs.nixlore.dev>
References: <372698@nixpkgs.nixlore.dev> <372698.rc1910673506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372698#discussion_r1910677662
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsixel/package.nix b/pkgs/by-name/li/libsixel/package.nix
> @@ -7,19 +7,33 @@
> [...]
> +  #
> +  # libsixel already uses vendored stb image loading to provide basic
> +  # implementations, but also allows for the "gd" library to be linked for
> +  # a wider set of image formats.
> +  # This pulls in a large amount of deps bloating the resulting library.
> +  #
> +  # Default off, but configurable in case you really need it.
> +  enable_image_loading_gd ? false,

Done.
