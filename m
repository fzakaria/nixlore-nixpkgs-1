From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Tue, 21 May 2024 08:22:02 +0000
Message-ID: <312884.rc1607866792@nixpkgs.nixlore.dev>
In-Reply-To: <312884.r2067896458@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.r2067896458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1607866792
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  openssl,
> +  ...
> +}:
> +let
> +  # NOTE: DeltaLake depends on this pyarrow-hotfix package. I don't think it is
> +  # used anywhere else.
> +  pyarrow-hotfix = buildPythonPackage rec {

It would be nice to make this a separate package even if nothing else uses it
