From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] polaris: 0.14.3 -> 0.15.0
Date: Wed, 12 Mar 2025 17:16:36 +0000
Message-ID: <379645.rc1991954527@nixpkgs.nixlore.dev>
In-Reply-To: <379645.patch.375c8aa69ed5@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev> <379645.patch.375c8aa69ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645#discussion_r1991954527
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = "agersant";
>      repo = "polaris";
> -    rev = version;
> -    hash = "sha256-2GHYIlEzRS7KXahdrxMjyIcPCNw8gXJw5/4ZpB/zT3Y=";
> +    tag = version;
> +    hash = "sha256-uwYNyco4IY6lF+QSVEOVVhZCJ4nRkj8gsgRA0UydLHU=";
>  
>      # The polaris version upstream in Cargo.lock is "0.0.0".

It seems this isn't the case in the tagged release, so I think all this can go :) https://github.com/agersant/polaris/commit/11989aef00118addb8aa43295e785dd9352dcbd0
