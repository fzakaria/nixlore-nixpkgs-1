From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 06 Nov 2025 16:48:44 +0000
Message-ID: <424464.rc2499865544@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.68e6fb9603ab@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.68e6fb9603ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2499865544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -42,8 +44,11 @@ buildGo124Module rec {
>      nodejs
>      npmHooks.npmConfigHook
>      pkg-config
> +    xorg.lndir
>    ];
>  
> +  runtimeInputs = plugins;

I am not sure for what we need this line.
