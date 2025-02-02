From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 15:39:51 +0000
Message-ID: <341963.rc1938520027@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.39fc872dac93@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.39fc872dac93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938520027
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-registration";
> +  version = "5.1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
> +
> +  src = fetchPypi {

Any reason for not using `fetchFromGitHub` ?
