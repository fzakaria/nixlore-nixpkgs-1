From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-currentuser: init at 0.6.1
Date: Sat, 30 Dec 2023 09:21:57 +0000
Message-ID: <276157.rc1438526264@nixpkgs.nixlore.dev>
In-Reply-To: <276157.rc1436093396@nixpkgs.nixlore.dev>
References: <276157@nixpkgs.nixlore.dev> <276157.rc1436093396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276157#discussion_r1438526264
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-currentuser/default.nix b/pkgs/development/python-modules/django-currentuser/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ hatchling ];
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  # Running `python manage.py test testapp` as in `make test` fails:
> +  # ModuleNotFoundError: No module named 'testapp'
> +  doCheck = false;

That command just installs dependencies.
You will notice that you should read the makefile from the line after that.

Then please read the django documentation for more information about django.
I've never used it, so I don't know anything about it.
https://docs.djangoproject.com/en/5.0/topics/settings/
