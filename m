From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Fri, 08 Nov 2024 07:53:00 +0000
Message-ID: <354253.rc1833861093@nixpkgs.nixlore.dev>
In-Reply-To: <354253.rc1833858993@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.rc1833858993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1833861093
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +      "-L${lib.getLib xorg.libX11}/lib"
> +      "-L${lib.getLib xorg.libxkbfile}/lib"
> +      "-L${lib.getLib libsecret}/lib"
> +      "-L${lib.getLib fontconfig}/lib"
> +      "-L${lib.getLib xorg.xorgproto}/lib"
> +    ];
> +  };
> +

@linsui Will this work? It doesn't find the libs in any ways but just suppose they are available.
