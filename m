From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-oauth-toolkit: 2.4.0 -> 3.0.1
Date: Fri, 08 Nov 2024 03:29:13 +0000
Message-ID: <353483.rc1833649737@nixpkgs.nixlore.dev>
In-Reply-To: <353483.patch.039d6ce63a13@nixpkgs.nixlore.dev>
References: <353483@nixpkgs.nixlore.dev> <353483.patch.039d6ce63a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353483#discussion_r1833649737
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
> @@ -18,29 +19,29 @@
> [...]
> -    hash = "sha256-nfLjjVp+6OsjFdJHUZ2gzZic/E/sCklj+YeFyb/EZdw=";
> +    hash = "sha256-Ya0KlX+vtLXN2Fgk0Gv7KemJCUTwkaH+4GQA1ByUlBY=";
>    };
>  
>    postPatch = ''
> -    sed -i '/cov/d' tox.ini
> +    sed -i '/cov/d' pyproject.toml
>    '';

This should have used the pytest-cov-stub instead.
