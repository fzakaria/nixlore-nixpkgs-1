From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.trafilatura: 1.7.0 -> 1.8.0
Date: Thu, 21 Mar 2024 07:19:25 +0000
Message-ID: <297585.rc1533346841@nixpkgs.nixlore.dev>
In-Reply-To: <297585.patch.b17002c524f0@nixpkgs.nixlore.dev>
References: <297585@nixpkgs.nixlore.dev> <297585.patch.b17002c524f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297585#discussion_r1533346841
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
> @@ -55,14 +62,16 @@ buildPythonPackage rec {
> [...]
> +  ];
>  
>    meta = with lib; {
>      description = "Python package and command-line tool designed to gather text on the Web";
> -    mainProgram = "trafilatura";
>      homepage = "https://trafilatura.readthedocs.io";
>      changelog = "https://github.com/adbar/trafilatura/blob/v${version}/HISTORY.md";
>      license = licenses.gpl3Plus;

License was changed to Apache 2.0 in version 1.8.0.

```suggestion
    license = licenses.asl20;
```
