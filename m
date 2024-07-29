From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 13:16:22 +0000
Message-ID: <325541.rc1695215018@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695215018
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +    };
> +  };
> +in
> +python.pkgs.buildPythonApplication rec {
> +  pname = "weblate";
> +  version = "5.6.2";
> +
> +  pyproject = true;

I actually have zero clue about this:

Do we prefer `pyproject = true;` or `format = "pyproject";`? Which one is the more recent convention?
