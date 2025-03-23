From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Sun, 23 Mar 2025 23:29:19 +0000
Message-ID: <377524.rc2009292401@nixpkgs.nixlore.dev>
In-Reply-To: <377524.rc1997730938@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.rc1997730938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r2009292401
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wlav";
> +    repo = pname;
> +    rev = "8bd9d9e10d658a33294a4ba9b2251bf1f9223469";
> +    hash = "sha256-IEwdJSXG6diz7j2N7WQys5na7+xj1CYu7J3FCkW9/AQ=";
> +  };

On top of this, trying a build with that specific tag means that it will error out requiring different versions of the cppyy dependencies.
