From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.raylib-python-cffi: fix build, add passthru tests
Date: Thu, 13 Mar 2025 13:06:14 +0000
Message-ID: <387993.rc1993482410@nixpkgs.nixlore.dev>
In-Reply-To: <387993.patch.cb8f76c0e4d5@nixpkgs.nixlore.dev>
References: <387993@nixpkgs.nixlore.dev> <387993.patch.cb8f76c0e4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387993#discussion_r1993482410
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -74,6 +76,10 @@ buildPythonPackage rec {
>        CoreVideo
>      ];
>  
> +  passthru.tests = import ./ppassthru-tests.nix {

typo
```suggestion
  passthru.tests = import ./passthru-tests.nix {
```
