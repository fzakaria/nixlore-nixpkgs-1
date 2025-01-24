From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.sigstore: 3.5.3 -> 3.6.1
Date: Fri, 24 Jan 2025 09:12:12 +0000
Message-ID: <374983.rc1928367346@nixpkgs.nixlore.dev>
In-Reply-To: <374983.rc1928356443@nixpkgs.nixlore.dev>
References: <374983@nixpkgs.nixlore.dev> <374983.rc1928356443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374983#discussion_r1928367346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "rfc3161_client";
> +    inherit version;
> +    hash = "sha256-YmYZ0SFUx5PANPxy/bBQQ7actMonjNsLiJGU6Hr3Fys=";
> +  };

Usually we prefer to use the raw source from GitHub.
Also, often the pypi archive doesn't include the tests.

If you can lake the switch here, I would advise to go for it.
