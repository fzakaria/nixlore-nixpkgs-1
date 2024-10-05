From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.recipe-scrapers: 15.1.0 -> 15.2.1
Date: Sat, 05 Oct 2024 12:52:33 +0000
Message-ID: <346498.rc1788584715@nixpkgs.nixlore.dev>
In-Reply-To: <346498.patch.8d195c341bc7@nixpkgs.nixlore.dev>
References: <346498@nixpkgs.nixlore.dev> <346498.patch.8d195c341bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346498#discussion_r1788584715
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "recipe-scrapers";
> -  version = "15.1.0";
> +  version = "15.2.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
