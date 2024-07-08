From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 14:40:01 +0000
Message-ID: <325541.rc1668773791@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1668762850@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1668762850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668773791
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cors-headers/default.nix b/pkgs/development/python-modules/django-cors-headers/default.nix
> @@ -2,30 +2,34 @@
> [...]
> +  version = "4.4.0";
> +  pyproject = true;
> +  build-system = [ setuptools ];
>  
>    src = fetchFromGitHub {
>      owner = "adamchainz";
> -    repo = "django-cors-headers";
> +    repo = pname;

> You can also send changes to existing packages in separate PRs for faster reviews and merges.

Makes sense, I'm working on that

> I believe repo = "django-cors-headers"; is still preferred, athough the two have no difference under buildPythonPackage rec.

I see this pattern in more than four thousand places all over Nixpkgs, are you sure? Not important for me though.
