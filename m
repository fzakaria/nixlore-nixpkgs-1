From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 08:26:26 +0000
Message-ID: <372053.rc1906730908@nixpkgs.nixlore.dev>
In-Reply-To: <372053.rc1906692853@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev> <372053.rc1906692853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053#discussion_r1906730908
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -112,6 +120,51 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  passthru =
> +    let
> +      packages = callPackage ./passthru-packages.nix { inherit appName; };

> No, but do we want them there ? I don't know.

I am not sure (@xiaoxiangmoe for inputs), we could just add a little tutorial on [how to use](https://github.com/NixOS/nixpkgs/pull/370873#issuecomment-2571333298) the "plugins"/"expansion packs" in the longDescription. Otherwise they will be invisible to the end user unless they look at the .nix file.
