From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.django: 4.2.x -> 5.2.x (bugfixes)
Date: Mon, 01 Sep 2025 11:36:50 +0000
Message-ID: <396590.rc2313712935@nixpkgs.nixlore.dev>
In-Reply-To: <396590.patch.08276b73ca1c@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev> <396590.patch.08276b73ca1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590#discussion_r2313712935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-jinja/default.nix b/pkgs/development/python-modules/django-jinja/default.nix
> @@ -3,37 +3,61 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "django-jinja";
>    version = "2.11.0";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```
