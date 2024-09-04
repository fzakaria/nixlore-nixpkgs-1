From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Wed, 04 Sep 2024 23:49:20 +0000
Message-ID: <339614.rc1744628612@nixpkgs.nixlore.dev>
In-Reply-To: <339614.patch.7eb51a716e4d@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev> <339614.patch.7eb51a716e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#discussion_r1744628612
X-GitHub-Login: emilazy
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

The convention here would be `1682-unstable-2024-08-02`, as silly as that is for this particular versioning scheme.
