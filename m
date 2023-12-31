From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 10:54:27 +0000
Message-ID: <277811.rc1438863796@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1438863796
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20451,6 +20451,8 @@ with pkgs;
>  
>    yodl = callPackage ../development/tools/misc/yodl { };
>  
> +  yourkit-java = callPackage ../development/tools/yourkit-java { };
> +

You can also add the package to a [by-name](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) directory instead.
