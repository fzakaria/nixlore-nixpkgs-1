From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lzip: 1.23 -> 1.24
Date: Wed, 31 Jan 2024 23:14:52 +0000
Message-ID: <285341.rc1473598126@nixpkgs.nixlore.dev>
In-Reply-To: <285341.rc1473446042@nixpkgs.nixlore.dev>
References: <285341@nixpkgs.nixlore.dev> <285341.rc1473446042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285341#discussion_r1473598126
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzip/package.nix b/pkgs/by-name/lz/lzip/package.nix
> @@ -7,12 +7,13 @@
> [...]
> +  version = "1.24";
>    outputs = [ "out" "man" "info" ];
>  
>    src = fetchurl {
>      url = "mirror://savannah/lzip/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-R5LAR93xXvKdVbqOaKGiHgy3aS2H7N9yBEGYZFgvKA0=";
> +    sha256 = "d42659229b10e066eeb6e81eb673cdd893b672e512d26719c2d95975556ca56c";
> +    # hash from release announcement

> IMHO, I don't think this comment is necessary here.

I don't think this comment is necessary here.
