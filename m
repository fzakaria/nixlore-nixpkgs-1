From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pympler: normalize pname
Date: Fri, 22 Mar 2024 10:54:56 +0000
Message-ID: <297052.rc1535399489@nixpkgs.nixlore.dev>
In-Reply-To: <297052.patch.007cb5729087@nixpkgs.nixlore.dev>
References: <297052@nixpkgs.nixlore.dev> <297052.patch.007cb5729087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297052#discussion_r1535399489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
> @@ -8,11 +8,12 @@
> [...]
>    version = "1.0.1";
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    pname = "Pympler";
> +    inherit version;
>      sha256 = "993f1a3599ca3f4fcd7160c7545ad06310c9e12f70174ae7ae8d4e25f6c5d3fa";
>    };

We should replace pname in line 25 with the literal string.
