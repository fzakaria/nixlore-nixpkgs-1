From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.trackpy: 0.6.1 -> 0.6.2
Date: Thu, 07 Mar 2024 14:44:08 +0000
Message-ID: <290927.rc1516272466@nixpkgs.nixlore.dev>
In-Reply-To: <290927.patch.c51fb70d5f66@nixpkgs.nixlore.dev>
References: <290927@nixpkgs.nixlore.dev> <290927.patch.c51fb70d5f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290927#discussion_r1516272466
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "trackpy";
> -  version = "0.6.1";
> +  version = "0.6.2";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
