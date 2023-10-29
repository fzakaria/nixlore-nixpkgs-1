From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxext-opengraph: 0.8.2 -> 0.9.0
Date: Sun, 29 Oct 2023 07:03:47 +0000
Message-ID: <263973.rc1375380637@nixpkgs.nixlore.dev>
In-Reply-To: <263973.patch.e6e9c06a0234@nixpkgs.nixlore.dev>
References: <263973@nixpkgs.nixlore.dev> <263973.patch.e6e9c06a0234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263973#discussion_r1375380637
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxext-opengraph/default.nix b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      sphinx
> -    matplotlib
> +    matplotlib # Optional dependency

How about moving matplotlib to nativeCheckInputs and letting the user choose whether or not to install it?
