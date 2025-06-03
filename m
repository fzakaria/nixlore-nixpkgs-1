From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymunk: 6.11.1 -> 7.0.1
Date: Tue, 03 Jun 2025 22:47:34 +0000
Message-ID: <413485.rc2125066393@nixpkgs.nixlore.dev>
In-Reply-To: <413485.patch.da6ed8ace710@nixpkgs.nixlore.dev>
References: <413485@nixpkgs.nixlore.dev> <413485.patch.da6ed8ace710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413485#discussion_r2125066393
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
> @@ -11,14 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pymunk";
> -  version = "6.11.1";
> +  version = "7.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
