From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: migrate to by-name, modernize, adopt
Date: Sat, 15 Feb 2025 00:47:17 +0000
Message-ID: <382117.rc1956957830@nixpkgs.nixlore.dev>
In-Reply-To: <382117.patch.45546084f346@nixpkgs.nixlore.dev>
References: <382117@nixpkgs.nixlore.dev> <382117.patch.45546084f346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382117#discussion_r1956957830
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proselint/package.nix b/pkgs/by-name/pr/proselint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "proselint";
> +  version = "0.14.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-YklkJyvqFHZ+XfJWHYfdMHZ5OMjLUvsjWFvDdYBoDoY=";
> +  };

fetchFromGitHub is preferred nowadays
