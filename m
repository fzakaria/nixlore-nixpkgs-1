From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 17:11:45 +0000
Message-ID: <413747.rc2132567526@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.d6f9c4d2edb7@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.d6f9c4d2edb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132567526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal-api/default.nix b/pkgs/development/python-modules/nominal-api/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    conjure-python-client
> +  ];
> +
> +  pythonImportsCheck = [ "nominal_api" ];
> +
> +  meta = {
> +    description = "Generated conjure client for the Nominal API";
> +    homepage = "https://github.com/nominal-io/nominal-client";

same here
