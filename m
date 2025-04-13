From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.djangosaml2: 1.9.3 -> 1.10.1
Date: Sun, 13 Apr 2025 13:55:20 +0000
Message-ID: <398023.rc2041130797@nixpkgs.nixlore.dev>
In-Reply-To: <398023.patch.975318de1810@nixpkgs.nixlore.dev>
References: <398023@nixpkgs.nixlore.dev> <398023.patch.975318de1810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398023#discussion_r2041130797
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangosaml2/default.nix b/pkgs/development/python-modules/djangosaml2/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "djangosaml2";
> -  version = "1.9.3";
> +  version = "1.10.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
