From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:51:57 +0000
Message-ID: <354836.rc1835522644@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.558d85a584d5@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.558d85a584d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835522644
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manageprojects/default.nix b/pkgs/development/python-modules/manageprojects/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    autopep8
> +    flake8
> +    flake8-bugbear
> +    pyupgrade
> +    refurb
> +    codespell
> +    mypy
> +    (cli-base-utilities.overridePythonAttrs { doCheck = false; })

I'm assuming this is overridden for the same reason as manage-django-project. It should have the same comment
