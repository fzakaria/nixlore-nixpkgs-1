From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.drms: fix build
Date: Mon, 11 Nov 2024 12:20:11 +0000
Message-ID: <354984.rc1836589681@nixpkgs.nixlore.dev>
In-Reply-To: <354984.rc1836064327@nixpkgs.nixlore.dev>
References: <354984@nixpkgs.nixlore.dev> <354984.rc1836064327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354984#discussion_r1836589681
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drms/default.nix b/pkgs/development/python-modules/drms/default.nix
> @@ -44,16 +44,19 @@ buildPythonPackage rec {
>      pytest-doctestplus
>    ];
>  
> -  disabledTests = [ "test_query_hexadecimal_strings" ];
> +  disabledTests = [
> +    "test_query_hexadecimal_strings"

Oh, sorry, I saw wrong. 🤦
