From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: fix playback for proxied video streaming
Date: Mon, 02 Dec 2024 01:34:38 +0000
Message-ID: <360926.rc1865105584@nixpkgs.nixlore.dev>
In-Reply-To: <360926.patch.0cc514472fac@nixpkgs.nixlore.dev>
References: <360926@nixpkgs.nixlore.dev> <360926.patch.0cc514472fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360926#discussion_r1865105584
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
> @@ -86,6 +87,14 @@ crystal.buildCrystalPackage rec {
>      sqlite
>    ];
>  
> +  patches = [
> +    # Fix proxied video streaming: https://github.com/iv-org/invidious/pull/4992
> +    (fetchpatch {
> +      url = "https://github.com/iv-org/invidious/pull/4992.patch";

This is an unstable url
