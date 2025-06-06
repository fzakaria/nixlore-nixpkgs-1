From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 17:23:37 +0000
Message-ID: <413747.rc2132583076@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2132566311@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2132566311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132583076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dependencies = [ protobuf ];
> +
> +  pythonImportsCheck = [ "nominal_api_protos" ];
> +
> +  meta = {
> +    description = "Generated protobuf client for the Nominal API";
> +    homepage = "https://github.com/nominal-io/nominal-client";

PyPI is fine for now but please ask upstream to publish a repo.
