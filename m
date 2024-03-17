From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:29:42 +0000
Message-ID: <296581.rc1527467125@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527458495@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527458495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527467125
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -13,7 +13,7 @@ let
>      "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin"
>  
>      # FreeBSD
> -    "i686-freebsd13" "x86_64-freebsd13"
> +    "i686-freebsd" "x86_64-freebsd"

This was discussed here: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1984834380
