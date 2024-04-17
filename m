From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.editdistpy: 0.1.3 -> 0.1.4
Date: Wed, 17 Apr 2024 17:53:12 +0000
Message-ID: <304837.rc1569242659@nixpkgs.nixlore.dev>
In-Reply-To: <304837.patch.9e8f3a70da89@nixpkgs.nixlore.dev>
References: <304837@nixpkgs.nixlore.dev> <304837.patch.9e8f3a70da89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304837#discussion_r1569242659
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/editdistpy/default.nix b/pkgs/development/python-modules/editdistpy/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "editdistpy";
> -  version = "0.1.3";
> +  version = "0.1.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

need drop python 3.6 support
```suggestion
  disabled = pythonOlder "3.8";
```
