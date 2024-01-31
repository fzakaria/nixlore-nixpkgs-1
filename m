From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 16:17:25 +0000
Message-ID: <278454.rc1473098752@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1473094638@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1473094638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1473098752
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    python-slugify
> +    pyyaml
> +    rapidfuzz
> +    recipe-scrapers
> +    sqlalchemy
> +    tzdata
> +    uvicorn
> +  ];

Ah and of course, make sure you use `propagatedBuildInputs = with python.pkgs; [ ... ];` to use those overrides.
