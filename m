From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode: init at 0.5.3
Date: Tue, 01 Apr 2025 21:50:17 +0000
Message-ID: <394565.rc2023723991@nixpkgs.nixlore.dev>
In-Reply-To: <394565.rc2023706280@nixpkgs.nixlore.dev>
References: <394565@nixpkgs.nixlore.dev> <394565.rc2023706280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394565#discussion_r2023723991
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tree-sitter-language-pack";
> +  version = "0.6.1";
> +  pyproject = true;
> +
> +  # The pypi archive already contains the parsers

I rephrased the comment in a more specific manner.
