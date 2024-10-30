From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.htmltools: 0.5.3 -> 0.6.0
Date: Wed, 30 Oct 2024 13:00:38 +0000
Message-ID: <352294.rc1822577435@nixpkgs.nixlore.dev>
In-Reply-To: <352294.patch.ab1f1910e05a@nixpkgs.nixlore.dev>
References: <352294@nixpkgs.nixlore.dev> <352294.patch.ab1f1910e05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352294#discussion_r1822577435
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmltools/default.nix b/pkgs/development/python-modules/htmltools/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "htmltools";
> -  version = "0.5.3";
> +  version = "0.6.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
