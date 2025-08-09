From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tensorpotential: init at 0.5.1
Date: Sat, 09 Aug 2025 03:48:01 +0000
Message-ID: <420514.rc2264427887@nixpkgs.nixlore.dev>
In-Reply-To: <420514.patch.27ec9fc687d7@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev> <420514.patch.27ec9fc687d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514#discussion_r2264427887
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ICAMS";
> +    repo = "grace-tensorpotential";
> +    rev = "0.5.1";
> +    hash = "sha256-nVIHW2aiV79Ul07lqt/juGc8oPYJUeb7TLtqMyOQjGs=";
> +  };
> +

You need to define the dependencies from the [pyproject.toml](https://github.com/ICAMS/grace-tensorpotential/blob/4b0314b912ddbcebb54a0812d635b89c9b6223dd/pyproject.toml#L24C1-L35C2)
