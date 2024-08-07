From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 07 Aug 2024 19:47:26 +0000
Message-ID: <321026.rc1707775685@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1691959030@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1691959030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1707775685
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15880,6 +15880,7 @@ with pkgs;
>    openjdk_headless = jdk_headless;
>  
>    graalvmCEPackages = callPackage ../development/compilers/graalvm/community-edition { };
> +  graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });

I've updated the PR, please let me know what you think
