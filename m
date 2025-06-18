From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mcp-server: init at 0.5.4
Date: Wed, 18 Jun 2025 14:19:35 +0000
Message-ID: <417101.rc2154738156@nixpkgs.nixlore.dev>
In-Reply-To: <417101.rc2154110751@nixpkgs.nixlore.dev>
References: <417101@nixpkgs.nixlore.dev> <417101.rc2154110751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417101#discussion_r2154738156
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    django
> +    djangorestframework
> +    inflection
> +    mcp
> +    uritemplate
> +  ];
> +
> +  postInstall = ''

DJANGO_SETTINGS_MODULE is supposed to be set for all django apps anyway (or configured via settings.configure() at runtime) https://docs.djangoproject.com/en/dev/topics/settings/#custom-default-settings
