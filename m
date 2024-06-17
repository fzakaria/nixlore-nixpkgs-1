From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2023-11-28 -> 4.0.0
Date: Mon, 17 Jun 2024 16:12:10 +0000
Message-ID: <304866.rc1643068352@nixpkgs.nixlore.dev>
In-Reply-To: <304866.patch.425aa3c3d191@nixpkgs.nixlore.dev>
References: <304866@nixpkgs.nixlore.dev> <304866.patch.425aa3c3d191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304866#discussion_r1643068352
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -23,21 +23,20 @@
> [...]
> +  darwin,
> +  sparsehash,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-mapnik";
> -  version = "unstable-2023-02-23";
> +  version = "unstable-2024-02-22";

```suggestion
  version = "3.0.16-unstable-2024-02-22";
```
