From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Sun, 02 Jun 2024 22:18:00 +0000
Message-ID: <305426.rc1623661881@nixpkgs.nixlore.dev>
In-Reply-To: <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1623661881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  pythonNamespaces = [ "sphinxcontrib" ];
> +
> +  meta = with lib; {
> +    description = "sphinxcontrib-moderncmakedomain is a Sphinx extension which renders CMake documentation.";
> +    homepage = "https://github.com/scikit-build/moderncmakedomain";
> +    license = licenses.bsd3;
> +    maintainers = teams.sphinx.members;

This probably belongs more to the scikit people than the general sphinx
