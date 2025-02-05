From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylette: init at 4.0.0
Date: Wed, 05 Feb 2025 14:45:40 +0000
Message-ID: <373544.rc1943076205@nixpkgs.nixlore.dev>
In-Reply-To: <373544.rc1943062435@nixpkgs.nixlore.dev>
References: <373544@nixpkgs.nixlore.dev> <373544.rc1943062435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373544#discussion_r1943076205
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "Pillow = \">=9.3,<11.0\"" "Pillow = \"^11\""
> +    substituteInPlace pyproject.toml \

Sure, I can use "pythonRelaxDeps" for "Pillow". I'll check this afternoon.
