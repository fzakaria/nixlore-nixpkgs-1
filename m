From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: add Darwin support
Date: Sat, 09 Dec 2023 19:24:23 +0000
Message-ID: <273080.rc1421553389@nixpkgs.nixlore.dev>
In-Reply-To: <273080.rc1421433580@nixpkgs.nixlore.dev>
References: <273080@nixpkgs.nixlore.dev> <273080.rc1421433580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273080#discussion_r1421553389
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ibm-sw-tpm2/default.nix b/pkgs/tools/security/ibm-sw-tpm2/default.nix
> @@ -30,12 +35,14 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = "src";
>  
> +  inherit makefile;
> +

Oh, I'm completely wrong, sorry.
