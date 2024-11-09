From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:47:02 +0000
Message-ID: <354836.rc1835521799@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.58b254d97f02@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.58b254d97f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835521799
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-huey-monitor/default.nix b/pkgs/development/python-modules/django-huey-monitor/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pytestCheckHook
> +    pytest-django
> +    model-bakery
> +    packaging
> +    typeguard
> +    colorlog
> +    manage-django-project
> +    pkgs.gnumake

this should be already included in the stdenv
```suggestion
```
