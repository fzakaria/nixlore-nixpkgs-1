From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 05:35:00 +0000
Message-ID: <422602.rc2186741316@nixpkgs.nixlore.dev>
In-Reply-To: <422602.patch.d4109acb630b@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev> <422602.patch.d4109acb630b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#discussion_r2186741316
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -20,11 +21,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      owner = "dprint";
>      repo = "dprint";
>      tag = finalAttrs.version;
> -    hash = "sha256-6AgbKH5f7N/yYqq7KBVHOqYbyuZkjFSaYwZwIXsgd9o=";
> +    hash = "sha256-Lt6CzSzppu5ULhzYN5FTCWtWK3AA4/8jRzXgQkU4Tco=";
>    };
>  
> +  cargoPatches = [

My apologies for submitting the patch without a draft PR. It appears the issue was resolved by setting an environment variable, making the patch and additional inputs unnecessary.

https://github.com/NixOS/nixpkgs/pull/422610
