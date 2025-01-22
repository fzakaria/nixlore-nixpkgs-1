From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.sigstore: 3.5.3 -> 3.6.1
Date: Wed, 22 Jan 2025 17:27:56 +0000
Message-ID: <374983.rc1925705308@nixpkgs.nixlore.dev>
In-Reply-To: <374983.patch.a1009efabf31@nixpkgs.nixlore.dev>
References: <374983@nixpkgs.nixlore.dev> <374983.patch.a1009efabf31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374983#discussion_r1925705308
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "rfc3161_client";
> +    inherit version;
> +    hash = "sha256-YmYZ0SFUx5PANPxy/bBQQ7actMonjNsLiJGU6Hr3Fys=";
> +  };
> +
> +  pyproject = true;

```suggestion
  version = "1.0.0";
  pyproject = true;

  src = fetchPypi {
    pname = "rfc3161_client";
    inherit version;
    hash = "sha256-YmYZ0SFUx5PANPxy/bBQQ7actMonjNsLiJGU6Hr3Fys=";
  };

```
Any reason for not using `fetchFromGitHub` ?
