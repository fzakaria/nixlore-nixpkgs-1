From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scipopt-papilo: 2.4.1 -> 2.4.2
Date: Wed, 16 Apr 2025 21:22:29 +0000
Message-ID: <399130.rc2047780365@nixpkgs.nixlore.dev>
In-Reply-To: <399130.patch.021c84ef1035@nixpkgs.nixlore.dev>
References: <399130@nixpkgs.nixlore.dev> <399130.patch.021c84ef1035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399130#discussion_r2047780365
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
> @@ -12,7 +12,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "scipopt-papilo";
> -  version = "2.4.1";
> +  version = "2.4.2";
>  
>    # To correlate scipVersion and version, check: https://scipopt.org/#news
>    scipVersion = "9.2.1";

Should be 9.2.2
