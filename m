From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The OracleJDK Dehaunting
Date: Sat, 02 Nov 2024 16:07:44 +0000
Message-ID: <353043.rc1826594263@nixpkgs.nixlore.dev>
In-Reply-To: <353043.rc1826498551@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev> <353043.rc1826498551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043#discussion_r1826594263
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ oraclejre ];
> +  buildInputs = [ jre8 ];

Thanks, no worries. I take it you are not interested in maintaining the package, then? As it has been unmaintained upstream since 2017 (and upstream [says as much](https://isg.beel.org/blog/2021/05/10/2021-update-for-docears-google-scholar-parser-library-to-fetch-metadata-for-pdf-files/)) and it doesn’t have a maintainer invested in it, perhaps we should simply drop this package instead.
