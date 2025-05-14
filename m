From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-tippy: init at 0.4.3
Date: Wed, 14 May 2025 23:07:04 +0000
Message-ID: <406963.rc2089885100@nixpkgs.nixlore.dev>
In-Reply-To: <406963.patch.12ed9e2343b0@nixpkgs.nixlore.dev>
References: <406963@nixpkgs.nixlore.dev> <406963.patch.12ed9e2343b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406963#discussion_r2089885100
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-tippy/default.nix b/pkgs/development/python-modules/sphinx-tippy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "sphinx_tippy"
> +  ];
> +
> +  meta = {
> +    description = "Get rich tool tips in your sphinx documentation";
> +    homepage = "https://pypi.org/project/sphinx_tippy/";

github page is preferred if you switch the src
