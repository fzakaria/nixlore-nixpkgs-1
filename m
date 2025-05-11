From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Sun, 11 May 2025 14:04:43 +0000
Message-ID: <401770.rc2083533342@nixpkgs.nixlore.dev>
In-Reply-To: <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev> <401770.patch.a1b841ad9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#discussion_r2083533342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  preCheck = ''
> +    export PYTHONPATH=tests:$PYTHONPATH
> +    export DJANGO_SETTINGS_MODULE=test_project.settings
> +  '';
> +
> +  pythonRelaxDeps = true;

And this below `dependencies`.
