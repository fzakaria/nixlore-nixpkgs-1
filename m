From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mupdf: 1.23.0 -> 1.23.5; only build and install shared libraries
Date: Thu, 02 Nov 2023 11:12:12 +0000
Message-ID: <261113.rc1379942890@nixpkgs.nixlore.dev>
In-Reply-To: <261113.patch.09ab507c1624@nixpkgs.nixlore.dev>
References: <261113@nixpkgs.nixlore.dev> <261113.patch.09ab507c1624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261113#discussion_r1379942890
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libclang/default.nix b/pkgs/development/python-modules/libclang/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  inherit (libclang) version src;
> +
> +  buildInputs = [ setuptools ];
> +
> +  postUnpack = ''
> +    # set source root to python bindings
> +    sourceRoot="$sourceRoot/clang/bindings/python"

    sourceRoot="$sourceRoot/bindings/python"
