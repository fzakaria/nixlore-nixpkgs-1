From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-coveragepy-result: init at 0.0.8
Date: Mon, 23 Jun 2025 07:28:03 +0000
Message-ID: <411173.rc2160908949@nixpkgs.nixlore.dev>
In-Reply-To: <411173.rc2159428613@nixpkgs.nixlore.dev>
References: <411173@nixpkgs.nixlore.dev> <411173.rc2159428613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411173#discussion_r2160908949
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-coveragepy-result/default.nix b/pkgs/development/python-modules/colcon-coveragepy-result/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];
> +
> +  meta = {
> +    description = "Colcon extension for collecting coverage.py results";
> +    homepage = "https://colcon.readthedocs.io/";

your suggestion ist wrong. But be glad, I've found a suitable compromisse.
