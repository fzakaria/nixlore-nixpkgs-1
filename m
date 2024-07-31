From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Wed, 31 Jul 2024 21:04:44 +0000
Message-ID: <331173.rc1699105701@nixpkgs.nixlore.dev>
In-Reply-To: <331173.rc1699077798@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.rc1699077798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1699105701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pathspec,
> +  tree-sitter-languages,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "grep-ast";
> +  version = "0.3.3";
> +

Yes, but it should work nonetheless. It's counter intuitive I agree.
