From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-registration: init at 5.1.0
Date: Sun, 02 Feb 2025 18:54:45 +0000
Message-ID: <378904.rc1938554632@nixpkgs.nixlore.dev>
In-Reply-To: <378904.patch.93342e3e44cb@nixpkgs.nixlore.dev>
References: <378904@nixpkgs.nixlore.dev> <378904.patch.93342e3e44cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378904#discussion_r1938554632
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "django_registration" ];
> +
> +  meta = {
> +    changelog = "https://github.com/ubernostrum/django-registration/blob/${version}/docs/changelog.rst";
> +    description = "User registration app for Django";
> +    downloadPage = "https://github.com/ubernostrum/django-registration";

Is this a replacement for `homepage` ?
