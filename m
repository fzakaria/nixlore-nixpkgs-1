From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dogpile-cache: 1.3.4 -> 1.4.0
Date: Wed, 30 Apr 2025 21:48:18 +0000
Message-ID: <403147.rc2069497273@nixpkgs.nixlore.dev>
In-Reply-To: <403147.patch.6ed0c0ff7df8@nixpkgs.nixlore.dev>
References: <403147@nixpkgs.nixlore.dev> <403147.patch.6ed0c0ff7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403147#discussion_r2069497273
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogpile-cache/default.nix b/pkgs/development/python-modules/dogpile-cache/default.nix
> @@ -13,15 +13,15 @@
>  
>  buildPythonPackage rec {
>    pname = "dogpile-cache";
> -  version = "1.3.4";
> +  version = "1.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.9";
```
