From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: 1.1.0 -> 1.1.2
Date: Thu, 13 Feb 2025 20:52:18 +0000
Message-ID: <381855.rc1955197161@nixpkgs.nixlore.dev>
In-Reply-To: <381855.patch.c85cb3976ccb@nixpkgs.nixlore.dev>
References: <381855@nixpkgs.nixlore.dev> <381855.patch.c85cb3976ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381855#discussion_r1955197161
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -57,10 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      repo = "ghostty";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-a2A/mt2xS19YEQB+cTPdew/a7xCnGWNvIOdO9QNqxm0=";
> +    hash = "sha256-Eg0Ujizr61GJrf9slwGuwE9sQ2IdEnG3KK7dgbtypyI=";
>    };
>  
> -  deps = callPackage ./deps.nix {
> +  deps = callPackage "${finalAttrs.src}/build.zig.zon.nix" {

IFD is causing CI to explode
