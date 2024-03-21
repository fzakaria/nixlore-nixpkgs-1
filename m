From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmldate: 1.7.0 -> 1.8.0
Date: Thu, 21 Mar 2024 07:05:34 +0000
Message-ID: <297636.rc1533334724@nixpkgs.nixlore.dev>
In-Reply-To: <297636.patch.b6225fcf790f@nixpkgs.nixlore.dev>
References: <297636@nixpkgs.nixlore.dev> <297636.patch.b6225fcf790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297636#discussion_r1533334724
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmldate/default.nix b/pkgs/development/python-modules/htmldate/default.nix
> @@ -44,14 +65,16 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with lib; {
> -    description = "Fast and robust extraction of original and updated publication dates from URLs and web pages";
> -    mainProgram = "htmldate";
> +    description = "Module for the extraction of original and updated publication dates from URLs and web pages";
>      homepage = "https://htmldate.readthedocs.io";
>      changelog = "https://github.com/adbar/htmldate/blob/v${version}/CHANGELOG.md";
>      license = licenses.gpl3Plus;

License was changed to Apache 2.0 in 1.8.0.

```suggestion
    license = licenses.asl20;
```
