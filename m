From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Wed, 18 Jun 2025 11:05:26 +0000
Message-ID: <409698.rc2154319241@nixpkgs.nixlore.dev>
In-Reply-To: <409698.rc2145920763@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev> <409698.rc2145920763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#discussion_r2154319241
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-reraise/default.nix b/pkgs/development/python-modules/pytest-reraise/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-mgNKoZ+2sinArTZhSwhLxzBTb4QfiT1LWBs7w5MHXWA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'poetry>=0.12' 'poetry-core>=1.0.0' \
> +      --replace-fail 'poetry.masonry' 'poetry.core.masonry'

I don't really have the time to do that right now. It might be upstreamable, but the project hasn't seen a commit in 2 year and has not had a release in 3 years.
