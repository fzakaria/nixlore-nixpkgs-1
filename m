From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ghome-foyer-api: init at 1.1.1
Date: Mon, 10 Feb 2025 16:42:28 +0000
Message-ID: <380790.rc1949495628@nixpkgs.nixlore.dev>
In-Reply-To: <380790.patch.9dd096c8076b@nixpkgs.nixlore.dev>
References: <380790@nixpkgs.nixlore.dev> <380790.patch.9dd096c8076b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380790#discussion_r1949495628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ghome-foyer-api/default.nix b/pkgs/development/python-modules/ghome-foyer-api/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-sup+j9GFGTR+HimpkpvvAqtgYWtJt2qCPZzLvMG8hzI=";
> +  };
> +
> +  buildInputs = [ hatchling ];
> +
> +  propagatedBuildInputs = [
> +    grpcio
> +    hatch-vcs

```suggestion
  buildInputs = [ hatch-vcs hatchling ];

  propagatedBuildInputs = [
    grpcio
```
