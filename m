From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Mon, 21 Apr 2025 23:47:22 +0000
Message-ID: <397878.rc2053120880@nixpkgs.nixlore.dev>
In-Reply-To: <397878.patch.30667074d789@nixpkgs.nixlore.dev>
References: <397878@nixpkgs.nixlore.dev> <397878.patch.30667074d789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397878#discussion_r2053120880
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "scspell";
> +  version = "2.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "myint";
> +    repo = "scspell";
> +    rev = "v${version}";

Tag
