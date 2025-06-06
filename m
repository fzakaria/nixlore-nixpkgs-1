From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 13:53:59 +0000
Message-ID: <413747.rc2132246351@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132246351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nominal-io";
> +    repo = "nominal-client";
> +    tag = "v${version}";
> +    hash = "sha256-GPwxDUHZSqlAQQrDiPO++/lRtW271mnawyiAnjoNMoM=";
> +  };
> +  build-system = [ hatchling ];
> +  nativeCheckInputs = [

goes below `dependencies` and I doubt all of them are needed
