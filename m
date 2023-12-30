From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: fix ipv6 detection compile error in configure script
Date: Sat, 30 Dec 2023 09:31:12 +0000
Message-ID: <277471.rc1438529438@nixpkgs.nixlore.dev>
In-Reply-To: <277471.patch.84563fcd998e@nixpkgs.nixlore.dev>
References: <277471@nixpkgs.nixlore.dev> <277471.patch.84563fcd998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277471#discussion_r1438529438
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -57,6 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-FsYqnErw9wPSi9pte783ukcFWtNBTXDexj4uYzbyqC0=";
>    };
>  
> +  patches = [
> +    # fix ipv6 autodetect compile error in configure script
> +    # remove once https://github.com/curl/curl/pull/12607 merged

I guess once it is _released_?
