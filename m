From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mygpoclient: 1.9 -> 1.10
Date: Sun, 11 May 2025 13:43:37 +0000
Message-ID: <405734.rc2083528317@nixpkgs.nixlore.dev>
In-Reply-To: <405734.patch.4d803ffe69d6@nixpkgs.nixlore.dev>
References: <405734@nixpkgs.nixlore.dev> <405734.patch.4d803ffe69d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405734#discussion_r2083528317
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
> @@ -1,22 +1,22 @@
> [...]
>      repo = "mygpoclient";
> -    rev = version;
> -    hash = "sha256-McHllitWiBiCdNuJlUg6K/vgr2l3ychu+KOx3r/UCv0=";
> +    tag = version;
> +    hash = "sha256-g4iPw6i8Gy3kvIjHCyGLJNHNb+osaCmc46hIryrodi8=";
>    };
>  
>    postPatch = ''

`postPatch` likely can be dropped.
