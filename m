From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mcp-server: init at 0.5.4
Date: Mon, 16 Jun 2025 02:28:48 +0000
Message-ID: <417101.rc2148943604@nixpkgs.nixlore.dev>
In-Reply-To: <417101.patch.a81ebaf39e1b@nixpkgs.nixlore.dev>
References: <417101@nixpkgs.nixlore.dev> <417101.patch.a81ebaf39e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417101#discussion_r2148943604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python, fetchFromGitHub, buildPythonPackage, }:
> +
> +buildPythonPackage rec {
> +  pname = "django-mcp-server";
> +  version = "unstable-2025-06-16";

Does not follow guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
Anyway, there are releases on PyPI so please ask upstream to add tags on GitHub.
