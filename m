From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.s3fs: 2024.9.0 -> 2024.12.0
Date: Sun, 05 Jan 2025 00:04:59 +0000
Message-ID: <368511.rc1903171620@nixpkgs.nixlore.dev>
In-Reply-To: <368511.patch.97da5b629aa8@nixpkgs.nixlore.dev>
References: <368511@nixpkgs.nixlore.dev> <368511.patch.97da5b629aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368511#discussion_r1903171620
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3fs/default.nix b/pkgs/development/python-modules/s3fs/default.nix
> @@ -11,14 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "s3fs";
> -  version = "2024.9.0";
> +  version = "2024.12.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
