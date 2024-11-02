From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The OracleJDK Dehaunting
Date: Sat, 02 Nov 2024 21:02:04 +0000
Message-ID: <353043.rc1826820325@nixpkgs.nixlore.dev>
In-Reply-To: <353043.rc1826710775@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev> <353043.rc1826710775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043#discussion_r1826820325
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15710,9 +15685,7 @@ with pkgs;
>  
>    spirv-llvm-translator = callPackage ../development/compilers/spirv-llvm-translator { };
>  
> -  sqldeveloper = callPackage ../development/tools/database/sqldeveloper {
> -    jdk = oraclejdk;
> -  };
> +  sqldeveloper = callPackage ../development/tools/database/sqldeveloper { };

I have to admit I was shocked to see an upstanding citizen like you associated with an Oracle package 😆
