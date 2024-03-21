From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaphandre: 0.5.0 -> 1.0.0
Date: Thu, 21 Mar 2024 07:57:09 +0000
Message-ID: <297444.rc1533384092@nixpkgs.nixlore.dev>
In-Reply-To: <297444.rc1532071574@nixpkgs.nixlore.dev>
References: <297444@nixpkgs.nixlore.dev> <297444.rc1532071574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297444#discussion_r1533384092
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
> @@ -13,16 +13,22 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-cXwgPYTgom4KrL/PH53Fk6ChtALuMYyJ/oTrUKHCrzE=";
> +    hash = "sha256-Y3TZJJ6ypZGGIEApDqiID7xWOSFTVjNQeDSomR3v5gY=";
>    };
>  
> -  cargoSha256 = "sha256-Vdkq9ShbHWepvIgHPjhKY+LmhjS+Pl84QelgEpen7Qs=";
> +  patches = [ ./cargo-version.patch ];

Sure! I didn't know this was available!
