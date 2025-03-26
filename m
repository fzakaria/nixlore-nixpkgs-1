From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pywikibot: 9.6.3 -> 10.0.0
Date: Wed, 26 Mar 2025 21:11:31 +0000
Message-ID: <389040.rc2015004770@nixpkgs.nixlore.dev>
In-Reply-To: <389040.patch.f7b1f84aff43@nixpkgs.nixlore.dev>
References: <389040@nixpkgs.nixlore.dev> <389040.patch.f7b1f84aff43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389040#discussion_r2015004770
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywikibot/default.nix b/pkgs/development/python-modules/pywikibot/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pywikibot";
> -  version = "9.6.3";
> +  version = "10.0.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
