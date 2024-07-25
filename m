From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charmcraft: 2.7.0 -> 3.1.1
Date: Thu, 25 Jul 2024 08:49:52 +0000
Message-ID: <329849.rc1691083189@nixpkgs.nixlore.dev>
In-Reply-To: <329849.rc1691063277@nixpkgs.nixlore.dev>
References: <329849@nixpkgs.nixlore.dev> <329849.rc1691063277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329849#discussion_r1691083189
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-platforms/default.nix b/pkgs/development/python-modules/craft-platforms/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=69.0" "setuptools"
> +
> +    substituteInPlace craft_platforms/__init__.py \
> +      --replace-fail "dev" "${version}"
> +  '';
> +
> +  build-system = [ setuptools-scm ];

Done!
