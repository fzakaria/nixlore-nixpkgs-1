From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Sun, 08 Jun 2025 23:09:19 +0000
Message-ID: <407500.rc2134851056@nixpkgs.nixlore.dev>
In-Reply-To: <407500.patch.bff6187159d8@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev> <407500.patch.bff6187159d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#discussion_r2134851056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparsebluray/default.nix b/pkgs/development/python-modules/pyparsebluray/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Ichunjo";
> +    repo = "pyparsebluray";
> +    tag = version;
> +    hash = "sha256-9G+pf4kZnj5ZkJj8qmymqdxCRVUTfGy3m9iF5BjiCxM=";
> +  };
> +

```suggestion

  build-system = [ setuptools ];

```
