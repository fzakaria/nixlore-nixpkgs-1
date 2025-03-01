From: "skrobul" <skrobul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystoneauth-websso: init at 0.2.0
Date: Sat, 01 Mar 2025 18:43:34 +0000
Message-ID: <386101.rc1976472541@nixpkgs.nixlore.dev>
In-Reply-To: <386101.rc1976464451@nixpkgs.nixlore.dev>
References: <386101@nixpkgs.nixlore.dev> <386101.rc1976464451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386101#discussion_r1976472541
X-GitHub-Login: skrobul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystoneauth-websso/default.nix b/pkgs/development/python-modules/keystoneauth-websso/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  disabled = pythonOlder "3.8";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-84GtBYOh/kYmMMk5Voyflw3NrBuxkV/Vj+ih8SbwzAo=";
> +  };

changed, but not sure if I'm using the `version` and `tag` correctly - please let me know if that needs to change (it's my first package)
