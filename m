From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Wed, 24 Jul 2024 02:39:26 +0000
Message-ID: <294314.rc1689033269@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1687549416@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1687549416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1689033269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "man"
>    ];
>  
> +  strictDeps = false; # TODO investigate why

I need this because I will investigate why strictDeps is breaking the build.
Further, I need to study this in a more in-depth manner, because it is not obvious why some dependencies should  be in, say, `depsBuildBuild`...
