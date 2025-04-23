From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Wed, 23 Apr 2025 13:42:44 +0000
Message-ID: <401089.rc2056092319@nixpkgs.nixlore.dev>
In-Reply-To: <401089.rc2055898233@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev> <401089.rc2055898233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#discussion_r2056092319
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
> @@ -76,8 +76,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://openimageio.org";
>      description = "Library and tools for reading and writing images";
> -    license = licenses.bsd3;
> -    maintainers = [ ];
> +    license = licenses.asl20;

Got it!
