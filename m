From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.latex2pydata: init at 0.2.0
Date: Sun, 02 Jun 2024 14:24:30 +0000
Message-ID: <314745.rc1623447975@nixpkgs.nixlore.dev>
In-Reply-To: <314745.patch.f27746b0df54@nixpkgs.nixlore.dev>
References: <314745@nixpkgs.nixlore.dev> <314745.patch.f27746b0df54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314745#discussion_r1623447975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2pydata/default.nix b/pkgs/development/python-modules/latex2pydata/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "latex2pydata";
> +  version = "0.2.0";
> +
> +  format = "pyproject";

This should be pyproject = true
