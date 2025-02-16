From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dragonmapper: init at 0.2.7
Date: Sun, 16 Feb 2025 21:59:35 +0000
Message-ID: <335514.rc1957424100@nixpkgs.nixlore.dev>
In-Reply-To: <335514.patch.c6f839f35b69@nixpkgs.nixlore.dev>
References: <335514@nixpkgs.nixlore.dev> <335514.patch.c6f839f35b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335514#discussion_r1957424100
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hanzidentifier/default.nix b/pkgs/development/python-modules/hanzidentifier/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "hanzidentifier";
> +  version = "1.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tsroten";
> +    repo = "hanzidentifier";
> +    rev = "v${version}";

tag
