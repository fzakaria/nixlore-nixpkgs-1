From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:11:15 +0000
Message-ID: <354836.rc1835527624@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1835522644@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1835522644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835527624
X-GitHub-Login: pyrox0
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

It's overridden to prevent a dependency loop since these packages depend on each other :woozy_face: will add a comment
