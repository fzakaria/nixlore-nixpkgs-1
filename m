From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-maintenance-mode: 0.21.1 -> 0.22.0
Date: Sun, 13 Apr 2025 13:55:59 +0000
Message-ID: <398021.rc2041130920@nixpkgs.nixlore.dev>
In-Reply-To: <398021.patch.dfcd19d8eb3d@nixpkgs.nixlore.dev>
References: <398021@nixpkgs.nixlore.dev> <398021.patch.dfcd19d8eb3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398021#discussion_r2041130920
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-maintenance-mode";
> -  version = "0.21.1";
> +  version = "0.22.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
