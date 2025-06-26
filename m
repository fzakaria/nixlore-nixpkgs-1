From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.niquests: init at 3.14.1
Date: Thu, 26 Jun 2025 06:02:02 +0000
Message-ID: <419602.rc2168198849@nixpkgs.nixlore.dev>
In-Reply-To: <419602.rc2166818097@nixpkgs.nixlore.dev>
References: <419602@nixpkgs.nixlore.dev> <419602.rc2166818097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419602#discussion_r2168198849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-60CNjI3d0pCk6L0nzM+Dbtg8CTppudZPudvY0MFFHvI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    rustfmt

The latter.
