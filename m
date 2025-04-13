From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django-phonenumber-field: 8.0.0 -> 8.1.0
Date: Sun, 13 Apr 2025 14:31:00 +0000
Message-ID: <398218.rc2041137603@nixpkgs.nixlore.dev>
In-Reply-To: <398218.patch.68dd7dfcff18@nixpkgs.nixlore.dev>
References: <398218@nixpkgs.nixlore.dev> <398218.patch.68dd7dfcff18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398218#discussion_r2041137603
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-phonenumber-field";
> -  version = "8.0.0";
> +  version = "8.1.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
