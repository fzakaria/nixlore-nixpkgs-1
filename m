From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 20:03:37 +0000
Message-ID: <396255.rc2030250631@nixpkgs.nixlore.dev>
In-Reply-To: <396255.rc2030243455@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.rc2030243455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030250631
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pythonOlder,
> +  mkdocs,
> +  pytestCheckHook,
> +  mock,
> +  pillow,
> +  ase,
> +}:
> +buildPythonPackage rec {

I know the contribution guide at least so far, so I know that you can only recommend it to me. I can also reject it if it is not essential for the pull request. Since I have already successfully submitted another python package using `rec`, I'll stick with it for now. I also find the links provided not very explanatory.
