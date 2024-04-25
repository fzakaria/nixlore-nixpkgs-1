From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankipandas: init at 0.3.15
Date: Thu, 25 Apr 2024 18:09:33 +0000
Message-ID: <304957.rc1579925696@nixpkgs.nixlore.dev>
In-Reply-To: <304957.patch.bcbb86ec7a77@nixpkgs.nixlore.dev>
References: <304957@nixpkgs.nixlore.dev> <304957.patch.bcbb86ec7a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304957#discussion_r1579925696
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ankipandas/default.nix b/pkgs/development/python-modules/ankipandas/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "ankipandas";
> +  version = "0.3.15";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-31kkXytwUHeua6TBZMyfuvmQa9KNKcK/ielwDqNj37w=";
> +  };

IMO using fetching sources with `fetchFromGitHub` is a better and more transparent way of fetching sources, even if it's a bit more verbose.
