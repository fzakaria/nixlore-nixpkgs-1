From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGraalvmNativeImage: switch to lib.extendMkDerivation
Date: Tue, 03 Jun 2025 23:03:49 +0000
Message-ID: <413663.rc2125082941@nixpkgs.nixlore.dev>
In-Reply-To: <413663.patch.4d134f63fdeb@nixpkgs.nixlore.dev>
References: <413663@nixpkgs.nixlore.dev> <413663.patch.4d134f63fdeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413663#discussion_r2125082941
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5755,10 +5755,7 @@ with pkgs;
>    openjdk_headless = jdk_headless;
>  
>    graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
> -  buildGraalvmNativeImage =

wow, yikes
