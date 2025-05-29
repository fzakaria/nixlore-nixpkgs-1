From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hererocks: init at 0.25.1
Date: Thu, 29 May 2025 13:56:03 +0000
Message-ID: <364309.rc2114035263@nixpkgs.nixlore.dev>
In-Reply-To: <364309.rc1957422879@nixpkgs.nixlore.dev>
References: <364309@nixpkgs.nixlore.dev> <364309.rc1957422879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364309#discussion_r2114035263
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hererocks/package.nix b/pkgs/by-name/he/hererocks/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  inherit pname version;
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-qItzaTz3dTz35BOSR6gfA8cbrEywNfXWv+INzd2G0QA=";
> +  };
> +

The documentation has been updated, the derivation is now fetching the source code from GitHub instead of PyPi.

See https://github.com/NixOS/nixpkgs/pull/405714.
