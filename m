From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{sumo,numericalunits}: fix build
Date: Sun, 16 Feb 2025 20:36:58 +0000
Message-ID: <382481.rc1957408919@nixpkgs.nixlore.dev>
In-Reply-To: <382481.rc1957408149@nixpkgs.nixlore.dev>
References: <382481@nixpkgs.nixlore.dev> <382481.rc1957408149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382481#discussion_r1957408919
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sumo/default.nix b/pkgs/development/python-modules/sumo/default.nix
> @@ -31,30 +32,35 @@ buildPythonPackage rec {
>      hash = "sha256-WoOW+JPo5x9V6LN+e8Vf3Q3ohHhQVK81s0Qk7oPn1Tk=";
>    };
>  
> -  nativeBuildInputs = [ cython ];
> +  nativeBuildInputs = [
> +    cython
> +  ];

Indeed, fixed. Rather cython is not needed.
