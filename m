From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Fri, 14 Feb 2025 09:57:37 +0000
Message-ID: <376156.rc1955871034@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1955867940@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1955867940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1955871034
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -105,142 +78,157 @@ stdenv.mkDerivation (
> [...]
> +      writableTmpDirAsHomeHook
> +    ]
> +    ++ lib.optionals hostPlatform.isLinux [
> +      copyDesktopItems
> +      makeWrapper
> +    ];
> +
> +  env.CI = "1";

Ok, let me add it
