From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dogpile-cache: 1.3.4 -> 1.4.0
Date: Fri, 09 May 2025 20:33:56 +0000
Message-ID: <405584.rc2082455968@nixpkgs.nixlore.dev>
In-Reply-To: <405584.patch.8229fdbb9dfb@nixpkgs.nixlore.dev>
References: <405584@nixpkgs.nixlore.dev> <405584.patch.8229fdbb9dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405584#discussion_r2082455968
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
