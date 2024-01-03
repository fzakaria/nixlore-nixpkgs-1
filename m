From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytest-qt: 4.2.0 -> 4.3.1
Date: Wed, 03 Jan 2024 19:44:04 +0000
Message-ID: <276532.rc1440866167@nixpkgs.nixlore.dev>
In-Reply-To: <276532.patch.8839815aabd1@nixpkgs.nixlore.dev>
References: <276532@nixpkgs.nixlore.dev> <276532.patch.8839815aabd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276532#discussion_r1440866167
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-qt/default.nix b/pkgs/development/python-modules/pytest-qt/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-qt";
> -  version = "4.2.0";
> +  version = "4.3.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
