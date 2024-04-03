From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: use pkgs.autoAddDriverRunpath
Date: Wed, 03 Apr 2024 08:14:29 +0000
Message-ID: <300294.rc1549217571@nixpkgs.nixlore.dev>
In-Reply-To: <300294.rc1548618698@nixpkgs.nixlore.dev>
References: <300294@nixpkgs.nixlore.dev> <300294.rc1548618698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300294#discussion_r1549217571
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -55,9 +56,9 @@ stdenv.mkDerivation rec {
>      hash = "sha256-LWco3A6zwdnAf8blU4qjW7PFEeZaTcJlVTwVrs7nwWM=";
>    };
>  
> -  nativeBuildInputs = [ cmake ]
> +  nativeBuildInputs = [ cmake]

@wegank thanks (I didn't push myself because I was afk)
