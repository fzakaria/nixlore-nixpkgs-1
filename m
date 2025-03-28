From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.equinox: 0.11.12 -> 0.12.1
Date: Fri, 28 Mar 2025 22:56:29 +0000
Message-ID: <394109.rc2019530744@nixpkgs.nixlore.dev>
In-Reply-To: <394109.patch.518017034c0d@nixpkgs.nixlore.dev>
References: <394109@nixpkgs.nixlore.dev> <394109.patch.518017034c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394109#discussion_r2019530744
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lineax/default.nix b/pkgs/development/python-modules/lineax/default.nix
> @@ -51,6 +48,17 @@ buildPythonPackage rec {
> [...]
> +    docs = [
> +      # hippogriffe (unpackaged)
> +      mkdocs
> +      # mkdocs-include-exclude-files (unpackaged)
> +      # mkdocs-ipynb (unpackaged)
> +      mkdocs-material
> +      pymdown-extensions
> +    ] ++ mkdocstrings.optional-dependencies.python;

Don't we normally omit the docs group?
