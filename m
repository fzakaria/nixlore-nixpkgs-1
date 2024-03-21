From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yesplaymusic: 0.4.7 -> 0.4.8-2
Date: Thu, 21 Mar 2024 15:30:58 +0000
Message-ID: <297735.rc1534151005@nixpkgs.nixlore.dev>
In-Reply-To: <297735.patch.c3bec58e7901@nixpkgs.nixlore.dev>
References: <297735@nixpkgs.nixlore.dev> <297735.patch.c3bec58e7901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297735#discussion_r1534151005
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yesplaymusic/package.nix b/pkgs/by-name/ye/yesplaymusic/package.nix
> @@ -76,13 +78,21 @@ if stdenv.isDarwin
>  then stdenv.mkDerivation {
>    inherit pname version src meta;
>  
> -  nativeBuildInputs = [ undmg ];
> +  nativeBuildInputs = [ _7zz makeWrapper ];
>  
>    sourceRoot = ".";
> +  dontUnpack = true;

```suggestion
```
