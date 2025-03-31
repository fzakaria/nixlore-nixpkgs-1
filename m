From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Mon, 31 Mar 2025 22:03:10 +0000
Message-ID: <393135.rc2021837303@nixpkgs.nixlore.dev>
In-Reply-To: <393135.patch.eb03e6c27955@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev> <393135.patch.eb03e6c27955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#discussion_r2021837303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdbtools/default.nix b/pkgs/development/python-modules/rdbtools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "rdbtools";
> +  version = "0.1.15";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-aJ5X5C9Dvcc+pOiT2WdoGZgNF5aGloJrafvZUfWXct4=";
> +  };

Have you tried using `fetchFromGitHub`?
