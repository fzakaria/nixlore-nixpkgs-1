From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 2.0.6 -> 2.1.6
Date: Thu, 29 Aug 2024 07:24:31 +0000
Message-ID: <335619.rc1735701638@nixpkgs.nixlore.dev>
In-Reply-To: <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
References: <335619@nixpkgs.nixlore.dev> <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335619#discussion_r1735701638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -32,42 +50,52 @@ let
> [...]
>      pnpmDeps = pnpm.fetchDeps {
>        inherit (finalAttrs) pname version src;
> -      hash = "sha256-apvU7nanzueaF7PEQL7EKjVT5z1M6I7PZpEIJxfKuCQ=";
> +      hash = "sha256-zGs1MWJ8TEFuHOoekCNIKQo2PBnp95xLz+R8mzeJXh8=";
>      };
>  
> -    ESBUILD_BINARY_PATH = "${lib.getExe esbuild-20-2}";
> +    ESBUILD_BINARY_PATH = "${lib.getExe esbuild_21-5}";

We can omit the string interpolation here
