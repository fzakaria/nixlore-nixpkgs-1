From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cantools: 39.4.13 -> 40.0.0
Date: Wed, 01 Jan 2025 16:16:32 +0000
Message-ID: <367411.rc1900425733@nixpkgs.nixlore.dev>
In-Reply-To: <367411.patch.c79ac86f7d23@nixpkgs.nixlore.dev>
References: <367411@nixpkgs.nixlore.dev> <367411.patch.c79ac86f7d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367411#discussion_r1900425733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
> @@ -18,14 +18,14 @@
>  
>  buildPythonPackage rec {
>    pname = "cantools";
> -  version = "39.4.13";
> +  version = "40.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
