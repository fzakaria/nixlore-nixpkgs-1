From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 17:02:43 +0000
Message-ID: <413747.rc2132555282@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2132244745@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2132244745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132555282
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-EYyBRmmCq4OA6xgf4JpajUtlJClkxxPn48Wmmy2mqN4=";
> +  };
> +  build-system = [ setuptools ];
> +  dependencies = [ protobuf ];
> +
> +  pythonImportsCheck = [ "nominal_api_protos" ];
> +
> +  meta = {

i left out changelog intentionally for `nominal-api` and `nominal-api-protos` as they're not available, but otherwise I have desc, homepage, maintainer, license on all.
