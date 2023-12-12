From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: 2023-04-14 -> 2023-11-27 (JDK 21)
Date: Tue, 12 Dec 2023 16:16:39 +0000
Message-ID: <271127.rc1424247495@nixpkgs.nixlore.dev>
In-Reply-To: <271127.rc1422933462@nixpkgs.nixlore.dev>
References: <271127@nixpkgs.nixlore.dev> <271127.rc1422933462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271127#discussion_r1424247495
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jextract/default.nix b/pkgs/development/tools/java/jextract/default.nix
> @@ -38,13 +38,13 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "openjdk";
>      repo = "jextract";
> -    rev = "cf3afe9ca71592c8ebb32f219707285dd1d5b28a";
> -    hash = "sha256-8qRD1Xg39vxtFAdguD8XvkQ8u7YzFU55MhyyJozVffo=";
> +    rev = "a3c3644580a5144840de341e7c1cbf7dc4de3206"; # Tweak build for JDK 21
> +    hash = "sha256-0Z8IskIF9GT3Y+Pah2G+TvCVGBK6++/1ctirv8ZsGBA=";

> Since jextract doesn't have any releases yet, I'd go with [openjdk/jextract@8730fcf](https://github.com/openjdk/jextract/commit/8730fcf05c229d035b0db52ee6bd82622e9d03e9) since it included a fix. But that's my personal opinion.

I agree. But I don't want to make any changes to this PR without approval from either @SharzyL or someone with merge permission, because I am anxious to see this PR get merged so there is _at least something_ in `nixpkgs` that works with JDK 21.
