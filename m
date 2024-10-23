From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-autoslug: init at 1.9.9
Date: Wed, 23 Oct 2024 20:32:39 +0000
Message-ID: <325891.rc1813497058@nixpkgs.nixlore.dev>
In-Reply-To: <325891.patch.c2ebd7ba7ca1@nixpkgs.nixlore.dev>
References: <325891@nixpkgs.nixlore.dev> <325891.patch.c2ebd7ba7ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325891#discussion_r1813497058
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-autoslug/default.nix b/pkgs/development/python-modules/django-autoslug/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  # django.core.exceptions.ImproperlyConfigured: Requested setting AUTOSLUG_SLUGIFY_FUNCTION, but settings are not configured.
> +  doCheck = false;
> +
> +  # django.core.exceptions.ImproperlyConfigured: Requested setting AUTOSLUG_SLUGIFY_FUNCTION, but settings are not configured.
> +  # pythonImportsCheck = [ "autoslug" ];

Is this package actually usable, perhaps with some additional setup?
