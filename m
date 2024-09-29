From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: Add xcodebuild to darwin build input.
Date: Sun, 29 Sep 2024 05:02:11 +0000
Message-ID: <340138.rc1779908670@nixpkgs.nixlore.dev>
In-Reply-To: <340138.rc1779908367@nixpkgs.nixlore.dev>
References: <340138@nixpkgs.nixlore.dev> <340138.rc1779908367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340138#discussion_r1779908670
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -34,6 +34,7 @@ buildNpmPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      cctools
>      xcbuild.xcrun
> +    xcbuild.xcodebuild

> error: attribute 'xcodebuild' missing

       at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/by-name/bi/bitwarden-cli/package.nix:37:5:

           36|     xcbuild.xcrun
           37|     xcbuild.xcodebuild
             |     ^
           38|   ];
