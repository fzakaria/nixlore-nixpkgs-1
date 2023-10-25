From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlite-migrate: init at version 0.1a2
Date: Wed, 25 Oct 2023 16:09:32 +0000
Message-ID: <263355.rc1372012399@nixpkgs.nixlore.dev>
In-Reply-To: <263355.rc1371986467@nixpkgs.nixlore.dev>
References: <263355@nixpkgs.nixlore.dev> <263355.rc1371986467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263355#discussion_r1372012399
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "0.1a2";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-wztAqe3TW0SQ4JX1XPWeA4KNJci5c3fNih97cmlPwRE=";

Thanks @h7x4 for pointing that out. Corrected now.
