From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:08:52 +0000
Message-ID: <530353.rc3406686433@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406686433
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612230852.A3iGFQOdqMK3gFlh8mTJAgjvRQH1yXw4okVwCfAAGYM@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "magillos";
> +    repo = "Cable";
> +    rev = finalAttrs.version;
> +    hash = "sha256-o5OsJ2mOUr+51C0oB3owKXDr9qvG+D7L07j6cGhrS1o=";
> +  };
> +
> +  pyproject = true;

I think also `__structuredAttrs = true;` needs to be set and `strictDeps = true;`
