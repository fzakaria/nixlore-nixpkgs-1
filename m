From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Sat, 07 Sep 2024 08:46:07 +0000
Message-ID: <339614.rc1748011702@nixpkgs.nixlore.dev>
In-Reply-To: <339614.rc1744628612@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev> <339614.rc1744628612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#discussion_r1748011702
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ibm-sw-tpm2/default.nix b/pkgs/tools/security/ibm-sw-tpm2/default.nix
> @@ -12,28 +11,18 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "ibm-sw-tpm2";
> -  version = "1682";
> +  version = "rev183-2024-08-02";

Thanks for the suggestion. Applied.
