From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Fri, 09 May 2025 22:20:00 +0000
Message-ID: <405715.rc2082568425@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2082568425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rctclient/default.nix b/pkgs/development/python-modules/rctclient/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  sphinx-autodoc-typehints,
> +  sphinx-rtd-theme,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rctclient";
> +  version = "0.0.4";
> +  format = "setuptools";

That's deprecated. Use `pyproject = true` and configure `build-system` instead.
