From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.busylight-for-humans: init at 0.32.0
Date: Mon, 15 Jul 2024 15:37:55 +0000
Message-ID: <307469.rc1678030396@nixpkgs.nixlore.dev>
In-Reply-To: <307469.patch.78df97642439@nixpkgs.nixlore.dev>
References: <307469@nixpkgs.nixlore.dev> <307469.patch.78df97642439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307469#discussion_r1678030396
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitvector-for-humans/default.nix b/pkgs/development/python-modules/bitvector-for-humans/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = version;
> +    hash = "sha256-GVTRD83tq/Hea53US4drOD5ruoYCLTVd24aZOSdDsSo=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'poetry>=0.12' 'poetry-core' \
> +      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'

Please send this change upstream.
