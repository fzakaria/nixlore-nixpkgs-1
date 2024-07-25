From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charmcraft: 2.7.0 -> 3.1.1
Date: Thu, 25 Jul 2024 08:49:45 +0000
Message-ID: <329849.rc1691083035@nixpkgs.nixlore.dev>
In-Reply-To: <329849.rc1691061260@nixpkgs.nixlore.dev>
References: <329849@nixpkgs.nixlore.dev> <329849.rc1691061260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329849#discussion_r1691083035
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-platforms/default.nix b/pkgs/development/python-modules/craft-platforms/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = "craft-platforms";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-KzskmSw7NsH1CAYjPf2281Ob71Jd6AhWxtp5tR3IqyU=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=69.0" "setuptools"

Removed! Copy/pasta - sorry!
