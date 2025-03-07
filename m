From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep-search: init at 1.1.0
Date: Fri, 07 Mar 2025 23:47:30 +0000
Message-ID: <385804.rc1985853129@nixpkgs.nixlore.dev>
In-Reply-To: <385804.r2668638811@nixpkgs.nixlore.dev>
References: <385804@nixpkgs.nixlore.dev> <385804.r2668638811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385804#discussion_r1985853129
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep-search/default.nix b/pkgs/development/python-modules/semgrep-search/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "semgrep-search";
> +  pyproject = true;
> +  pythonRelaxDeps = true;
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    hash = "sha256-Rhz7bd5YdR2l03Z9naj1ozj7HbpvEk6gd1YAJiGFL/U=";

nit: move hash below tag. not blocking.
