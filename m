From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodezator: init at 1.5.4
Date: Fri, 18 Apr 2025 20:35:46 +0000
Message-ID: <378920.rc2051093231@nixpkgs.nixlore.dev>
In-Reply-To: <378920.rc1957421135@nixpkgs.nixlore.dev>
References: <378920@nixpkgs.nixlore.dev> <378920.rc1957421135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378920#discussion_r2051093231
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodezator/package.nix b/pkgs/by-name/no/nodezator/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-qa7OWKoc45/giFHX6j9SGwQwWvLYfBDfMD09oiVfZUQ=";
> +  };

It's a new meta. I don't know why, just that people have told me to change my PRs to GH in the past.
