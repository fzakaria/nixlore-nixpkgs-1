From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-registration: init at 5.1.0
Date: Sun, 02 Feb 2025 20:37:52 +0000
Message-ID: <378904.rc1938574907@nixpkgs.nixlore.dev>
In-Reply-To: <378904.rc1938558052@nixpkgs.nixlore.dev>
References: <378904@nixpkgs.nixlore.dev> <378904.rc1938558052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378904#discussion_r1938574907
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "django_registration" ];
> +
> +  meta = {
> +    changelog = "https://github.com/ubernostrum/django-registration/blob/${version}/docs/changelog.rst";
> +    description = "User registration app for Django";
> +    homepage = "https://django-registration.readthedocs.io/en/${version}/";

Ok let's keep it this way then.
