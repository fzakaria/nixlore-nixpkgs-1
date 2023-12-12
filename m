From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: 2023-04-14 -> 2023-11-27 (JDK 21)
Date: Tue, 12 Dec 2023 16:17:51 +0000
Message-ID: <271127.rc1424249013@nixpkgs.nixlore.dev>
In-Reply-To: <271127.rc1422933462@nixpkgs.nixlore.dev>
References: <271127@nixpkgs.nixlore.dev> <271127.rc1422933462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271127#discussion_r1424249013
X-GitHub-Login: SharzyL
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

If you find these new changes useful, it is totally fine to include these new changes. Just remember to update the commit message, PR title and do tests. jextract have no release tags hence we can and only can pick commits from master.
