From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 17 Jul 2025 03:49:19 +0000
Message-ID: <415996.rc2212126474@nixpkgs.nixlore.dev>
In-Reply-To: <415996.rc2211962094@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev> <415996.rc2211962094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2212126474
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -106,19 +109,24 @@ let
> [...]
>    };
>  
> -  patches = [ ] ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
> +  #  src = fetchzip {
> +  #    name = "source";
> +  #    url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
> +  #    hash = "sha256-ERT/apulQ9ogA7Uk/AfjBee0rLjxEXItw6GwDOoysXk=";
> +  #  };

I don't know why I left that commented, ofc I forgot about it, thanks for the review.
