From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.datamodel-code-generator: init at 0.26.5
Date: Mon, 20 Jan 2025 23:25:04 +0000
Message-ID: <375348.rc1922907818@nixpkgs.nixlore.dev>
In-Reply-To: <375348.patch.9b75f5209329@nixpkgs.nixlore.dev>
References: <375348@nixpkgs.nixlore.dev> <375348.patch.9b75f5209329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375348#discussion_r1922907818
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rev = version;
> +    hash = "sha256-CYNEpQFIWR7i7I7YJ5q/34KNhtQ7cjya97Z0fyeO5g8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ">=4.1.0,<6.0" ">4.1.0"
> +  '';

could relaxDeps be used?
