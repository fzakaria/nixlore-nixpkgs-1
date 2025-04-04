From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysaml2: 7.5.0 -> 7.5.2
Date: Fri, 04 Apr 2025 09:11:24 +0000
Message-ID: <381222.rc2028423583@nixpkgs.nixlore.dev>
In-Reply-To: <381222.patch.768d5fa4e31c@nixpkgs.nixlore.dev>
References: <381222@nixpkgs.nixlore.dev> <381222.patch.768d5fa4e31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381222#discussion_r2028423583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -25,7 +26,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pysaml2";
> -  version = "7.5.0";
> +  version = "7.5.2";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

```suggestion
```
This is not relevant anymore.
