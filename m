From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.accuweather: 3.0.0 -> 4.0.0
Date: Tue, 19 Nov 2024 13:54:25 +0000
Message-ID: <356998.rc1848409493@nixpkgs.nixlore.dev>
In-Reply-To: <356998.patch.f6ce634c1bb7@nixpkgs.nixlore.dev>
References: <356998@nixpkgs.nixlore.dev> <356998.patch.f6ce634c1bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356998#discussion_r1848409493
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "accuweather";
> -  version = "3.0.0";
> +  version = "4.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```
