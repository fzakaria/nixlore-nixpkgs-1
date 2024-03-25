From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nanomq:_0.20.8_=E2=86=92_0.21.8?=
Date: Mon, 25 Mar 2024 21:52:19 +0000
Message-ID: <284345.rc1538281013@nixpkgs.nixlore.dev>
In-Reply-To: <284345.rc1536666263@nixpkgs.nixlore.dev>
References: <284345@nixpkgs.nixlore.dev> <284345.rc1536666263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284345#discussion_r1538281013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
> @@ -62,16 +62,16 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "NNG_ENABLE_TLS" true)
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-return-type -Wno-implicit-function-declaration -Wno-error=implicit-int";
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion";
>  
>    # disabled by default - not 100% reliable and making nanomq depend on
>    # mosquitto would annoy people

I am not sure exactly what ofborg is doing. You can take a look at logs by clicking details below.
