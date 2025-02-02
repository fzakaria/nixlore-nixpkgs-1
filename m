From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 16:07:53 +0000
Message-ID: <341963.rc1938525594@nixpkgs.nixlore.dev>
In-Reply-To: <341963.rc1938519951@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.rc1938519951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938525594
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "django-registration";
> +  version = "5.1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
> +

Yes, we still have a lot. It's not a big deal ofc.
