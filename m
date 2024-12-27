From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.gogol{,*}: unbreak
Date: Fri, 27 Dec 2024 18:11:55 +0000
Message-ID: <368578.rc1898653916@nixpkgs.nixlore.dev>
In-Reply-To: <368578.patch.0cbd903dcc4b@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev> <368578.patch.0cbd903dcc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578#discussion_r1898653916
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3049,3 +3044,35 @@ self: super: {
>    ] super.opencascade-hs;
>  
>  } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
> +
> +# Gogol Packages

I have added this section inspired by `configuration-tensorflow.nix`
