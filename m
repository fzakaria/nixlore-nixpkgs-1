From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.oldestSupportedReleaseIsAtLeast: rename from bad name
Date: Wed, 09 Oct 2024 00:19:11 +0000
Message-ID: <347258.rc1792640779@nixpkgs.nixlore.dev>
In-Reply-To: <347258.rc1792607930@nixpkgs.nixlore.dev>
References: <347258@nixpkgs.nixlore.dev> <347258.rc1792607930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347258#discussion_r1792640779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -2137,6 +2137,6 @@ rec {
>      "lib.zip is a deprecated alias of lib.zipAttrsWith." zipAttrsWith;
>  
>    # DEPRECATED
> -  cartesianProductOfSets = warnIf (isInOldestRelease 2405)
> +  cartesianProductOfSets = warnIf (oldestSupportedReleaseIsAtLeast 2405)
>      "lib.cartesianProductOfSets is a deprecated alias of lib.cartesianProduct." cartesianProduct;

Makes sense and again reminds me of NixOS/rfcs#33 :)
