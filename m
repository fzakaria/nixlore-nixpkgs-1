From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.django: 4.2.x -> 5.2.x (bugfixes)
Date: Mon, 01 Sep 2025 11:36:30 +0000
Message-ID: <396590.rc2313712291@nixpkgs.nixlore.dev>
In-Reply-To: <396590.patch.5c5a120b4e2c@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev> <396590.patch.5c5a120b4e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590#discussion_r2313712291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cryptography/default.nix b/pkgs/development/python-modules/django-cryptography/default.nix
> @@ -5,45 +5,55 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "django-cryptography";
> -  version = "1.1";
> +  version = "1.1-unstable-2024-02-16";
> +  pyproject = true;
> +
>    disabled = pythonOlder "3.7";

```suggestion
```
might as well
