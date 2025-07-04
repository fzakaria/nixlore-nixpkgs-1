From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Fri, 04 Jul 2025 23:07:16 +0000
Message-ID: <397611.rc2186182692@nixpkgs.nixlore.dev>
In-Reply-To: <397611.rc2181301841@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.rc2181301841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2186182692
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -105,28 +110,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      })
> +    ];
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
>    patches = [
>      ./plugin-search-dirs.patch
> -    ./fix-clang-build.patch # see https://github.com/YosysHQ/yosys/issues/2011

Seems to work indeed!
