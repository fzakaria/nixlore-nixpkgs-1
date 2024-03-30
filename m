From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx-rtd-dark-mode: init at 1.3.0
Date: Sat, 30 Mar 2024 15:26:59 +0000
Message-ID: <296444.rc1545437095@nixpkgs.nixlore.dev>
In-Reply-To: <296444.patch.7493cfa97499@nixpkgs.nixlore.dev>
References: <296444@nixpkgs.nixlore.dev> <296444.patch.7493cfa97499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296444#discussion_r1545437095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix b/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "sphinx_rtd_dark_mode"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Adds a toggleable dark mode to the Read the Docs theme for Sphinx.";
> +    homepage = "https://github.com/MrDogeBro/sphinx_rtd_dark_mode";
> +    changelog = "https://github.com/MrDogeBro/sphinx_rtd_dark_mode/releases/tag/v${version}";
> +    license = licenses.mit;

We require a maintainer for package submissions.
