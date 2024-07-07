From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Sun, 07 Jul 2024 16:59:32 +0000
Message-ID: <310093.rc1667730515@nixpkgs.nixlore.dev>
In-Reply-To: <310093.rc1667495509@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.rc1667495509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1667730515
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub
> +, lib
> +, python3Packages
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "git-autoshare";
> +  version = "1.0.0b6";
> +  pyproject = true;

Quoting from https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters

> you can use pyproject = true even if the package only has a setup.py
