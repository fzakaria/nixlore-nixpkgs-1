From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodezator: init at 1.5.4
Date: Thu, 29 May 2025 11:38:45 +0000
Message-ID: <378920.rc2113772193@nixpkgs.nixlore.dev>
In-Reply-To: <378920.rc1957421135@nixpkgs.nixlore.dev>
References: <378920@nixpkgs.nixlore.dev> <378920.rc1957421135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378920#discussion_r2113772193
X-GitHub-Login: theobori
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

The documentation has been updated, the derivation is now fetching the source code from GitHub instead of PyPi.

See https://github.com/NixOS/nixpkgs/pull/405714.
