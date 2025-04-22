From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 06:20:21 +0000
Message-ID: <397878.rc2053404339@nixpkgs.nixlore.dev>
In-Reply-To: <397878.rc2053120942@nixpkgs.nixlore.dev>
References: <397878@nixpkgs.nixlore.dev> <397878.rc2053120942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397878#discussion_r2053404339
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  version = "2.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "myint";
> +    repo = "scspell";
> +    rev = "v${version}";
> +    sha256 = "sha256-XiUdz+uHOJlqo+TWd1V/PvzkGJ2kPXzJJSe5Smfdgec=";

done
