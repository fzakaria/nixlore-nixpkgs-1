From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Wrap executables in environment containing numpy
Date: Thu, 01 Feb 2024 10:22:03 +0000
Message-ID: <285391.rc1474192365@nixpkgs.nixlore.dev>
In-Reply-To: <285391.rc1473936560@nixpkgs.nixlore.dev>
References: <285391@nixpkgs.nixlore.dev> <285391.rc1473936560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285391#discussion_r1474192365
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -190,8 +190,10 @@ stdenv.mkDerivation (finalAttrs: {
>        ++ darwinDeps
>        ++ nonDarwinDeps;
>  
> +  pythonPath = [ python3 python3.pkgs.numpy ];
> +

Sorry for nitpicking here. We use blank lines to separate sections of code and inside of section there is no blank like. If you look more closely to the code related to testing there is no blank like between for example `doInstallCheck` and `preCheck`.
