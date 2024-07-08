From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cors-headers: 3.13.0 -> 4.4.0
Date: Mon, 08 Jul 2024 21:58:06 +0000
Message-ID: <325598.rc1669379083@nixpkgs.nixlore.dev>
In-Reply-To: <325598.patch.d2925a613601@nixpkgs.nixlore.dev>
References: <325598@nixpkgs.nixlore.dev> <325598.patch.d2925a613601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325598#discussion_r1669379083
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cors-headers/default.nix b/pkgs/development/python-modules/django-cors-headers/default.nix
> @@ -2,30 +2,34 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "django-cors-headers";
> -  version = "3.13.0";
> -  format = "setuptools";
> +  version = "4.4.0";
> +  pyproject = true;
> +  build-system = [ setuptools ];

just before dependencies, please
