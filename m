From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-anymail: fix package
Date: Thu, 14 Dec 2023 15:13:17 +0000
Message-ID: <272050.rc1426855624@nixpkgs.nixlore.dev>
In-Reply-To: <272050.patch.1bd1b47005de@nixpkgs.nixlore.dev>
References: <272050@nixpkgs.nixlore.dev> <272050.patch.1bd1b47005de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272050#discussion_r1426855624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -5,45 +5,46 @@
> [...]
> +, responses
>  }:
>  
>  buildPythonPackage rec {
>    pname = "django-anymail";
>    version = "10.1";
>  
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
