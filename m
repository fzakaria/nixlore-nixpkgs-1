From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Tue, 22 Oct 2024 23:24:35 +0000
Message-ID: <331750.rc1811557777@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.e814754121e1@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.e814754121e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1811557777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-choices-field/default.nix b/pkgs/development/python-modules/django-choices-field/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  pythonImportsCheck = [ "django_choices_field" ];
> +
> +  meta = {
> +    description = "Django field that set/get django's new TextChoices/IntegerChoices enum";
> +    homepage = "https://github.com/bellini666/django-choices-field";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

and here
