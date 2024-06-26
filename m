From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 10:36:11 +0000
Message-ID: <320783.rc1654567833@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653246624@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653246624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1654567833
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +buildPythonPackage {
> +  inherit version;
> +  pname = drvPrefix;
> +
> +  src = symlinkJoin {
> +    name = "${drvPrefix}-source";
> +    paths = [
> +      (writeTextDir "${snakeCaseName}/__init__.py"

Hey, I'm sorry I copy-pasted the wrong link, I meant to refer to https://github.com/tree-sitter/py-tree-sitter (the same one I referred to in https://github.com/NixOS/nixpkgs/pull/320783#pullrequestreview-2139084198). The official one isn't deprecated and still maintained, and is the one we have in nixpkgs.
