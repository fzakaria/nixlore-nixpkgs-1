From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pydantic-field: init at 0.3.13
Date: Tue, 15 Jul 2025 07:45:40 +0000
Message-ID: <411727.rc2206698873@nixpkgs.nixlore.dev>
In-Reply-To: <411727.rc2206179652@nixpkgs.nixlore.dev>
References: <411727@nixpkgs.nixlore.dev> <411727.rc2206179652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411727#discussion_r2206698873
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  django,
> +  pydantic,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-pydantic-field";
> +  version = "v0.3.12";

`version` shouldn't contain `v`.
