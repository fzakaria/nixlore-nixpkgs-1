From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: add geospatial team to maintainers
Date: Fri, 17 Nov 2023 13:40:23 +0000
Message-ID: <267614.rc1397328248@nixpkgs.nixlore.dev>
In-Reply-To: <267614.patch.2fe632cc11b2@nixpkgs.nixlore.dev>
References: <267614@nixpkgs.nixlore.dev> <267614.patch.2fe632cc11b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267614#discussion_r1397328248
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
> @@ -100,11 +100,11 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Python interface to PROJ library";
>      homepage = "https://github.com/pyproj4/pyproj";
>      changelog = "https://github.com/pyproj4/pyproj/blob/${src.rev}/docs/history.rst";
>      license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
