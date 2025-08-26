From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.37.0 -> 0.39.0
Date: Tue, 26 Aug 2025 15:33:52 +0000
Message-ID: <420463.rc2301391048@nixpkgs.nixlore.dev>
In-Reply-To: <420463.patch.d7d09402b308@nixpkgs.nixlore.dev>
References: <420463@nixpkgs.nixlore.dev> <420463.patch.d7d09402b308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420463#discussion_r2301391048
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
> @@ -17,7 +17,7 @@
>  
>  let
>    llvmMajor = lib.versions.major llvm.version;
> -  inherit (llvmPackages)
> +  inherit (llvmPackages_20)

please add a comment as to why llvm is pinned for future maintainers
