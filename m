From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Sat, 11 May 2024 17:30:12 +0000
Message-ID: <307792.rc1597482607@nixpkgs.nixlore.dev>
In-Reply-To: <307792.rc1597478023@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.rc1597478023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1597482607
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
> @@ -104,6 +105,8 @@ stdenv.mkDerivation (finalPackages: {
>      "--with-xkb-path=${xkeyboard_config}/share/X11/xkb"
>    ];
>  
> +  passthru.updateScript = nix-update-script {};

Done
