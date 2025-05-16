From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_telescope:_0.10.1_=E2=86=92_0.11?=
Date: Fri, 16 May 2025 06:46:39 +0000
Message-ID: <406082.rc2092436308@nixpkgs.nixlore.dev>
In-Reply-To: <406082.patch.fd33196b5d5b@nixpkgs.nixlore.dev>
References: <406082@nixpkgs.nixlore.dev> <406082.patch.fd33196b5d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406082#discussion_r2092436308
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telescope/package.nix b/pkgs/by-name/te/telescope/package.nix
> @@ -45,11 +45,11 @@ stdenv.mkDerivation rec {
>      "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
>    ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Telescope is a w3m-like browser for Gemini";
>      homepage = "https://www.telescope-browser.org/";

Maybe remove "www" from here, they don't have a certificate for that subdomain
