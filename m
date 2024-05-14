From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-ratelimit: init at 4.1.0
Date: Tue, 14 May 2024 11:46:41 +0000
Message-ID: <311385.rc1599879811@nixpkgs.nixlore.dev>
In-Reply-To: <311385.patch.eb85129277d5@nixpkgs.nixlore.dev>
References: <311385@nixpkgs.nixlore.dev> <311385.patch.eb85129277d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311385#discussion_r1599879811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ratelimit/default.nix b/pkgs/development/python-modules/django-ratelimit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    django
> +    django-redis
> +    pymemcache
> +  ];
> +

Can we easily execute https://github.com/jsocol/django-ratelimit/blob/main/django_ratelimit/tests.py ?
