From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: Add runtime dependencies
Date: Sun, 11 Feb 2024 10:32:38 +0000
Message-ID: <287978.rc1485567115@nixpkgs.nixlore.dev>
In-Reply-To: <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev> <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978#discussion_r1485567115
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -55,6 +57,7 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
>      django-cors-headers
>      django-crispy-forms
>      django-crispy-bootstrap4
> +    django-debug-toolbar

Still opposed to this, set `DEBUG=0` instead.
