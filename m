From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixel-font-knife: 0.0.12 -> 0.0.16
Date: Sat, 28 Jun 2025 22:38:03 +0000
Message-ID: <417445.rc2173543096@nixpkgs.nixlore.dev>
In-Reply-To: <417445.patch.58bef8aedf3f@nixpkgs.nixlore.dev>
References: <417445@nixpkgs.nixlore.dev> <417445.patch.58bef8aedf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417445#discussion_r2173543096
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
> @@ -13,15 +13,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pixel-font-knife";
> -  version = "0.0.12";
> +  version = "0.0.16";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

```suggestion
  disabled = pythonOlder "3.12";
```
