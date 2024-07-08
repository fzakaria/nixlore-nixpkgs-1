From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 18:35:28 +0000
Message-ID: <325541.rc1669102489@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1668762850@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1668762850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1669102489
X-GitHub-Login: GetPsyched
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

See https://github.com/nix-community/nixpkgs-lint/issues/21
