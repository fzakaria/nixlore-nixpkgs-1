From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-anymail: fix package
Date: Tue, 19 Dec 2023 12:58:40 +0000
Message-ID: <272050.rc1431372162@nixpkgs.nixlore.dev>
In-Reply-To: <272050.patch.1bd1b47005de@nixpkgs.nixlore.dev>
References: <272050@nixpkgs.nixlore.dev> <272050.patch.1bd1b47005de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272050#discussion_r1431372162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -5,46 +5,47 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "django-anymail";
>    version = "10.1";
>    format = "setuptools";
>  
> +  pyproject = true;

That won't work. The format line must be removed.
