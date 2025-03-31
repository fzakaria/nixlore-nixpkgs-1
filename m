From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tnefparse: init at 1.4.0
Date: Mon, 31 Mar 2025 22:49:21 +0000
Message-ID: <394986.rc2021880284@nixpkgs.nixlore.dev>
In-Reply-To: <394986.patch.365f29bf5fed@nixpkgs.nixlore.dev>
References: <394986@nixpkgs.nixlore.dev> <394986.patch.365f29bf5fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394986#discussion_r2021880284
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tnefparse/default.nix b/pkgs/development/python-modules/tnefparse/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pytest-console-scripts,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tnefparse";
> +  version = "1.4.0";
> +
> +  format = "setuptools";

done
