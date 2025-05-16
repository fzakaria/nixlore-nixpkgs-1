From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:31:43 +0000
Message-ID: <407718.rc2093698205@nixpkgs.nixlore.dev>
In-Reply-To: <407718.patch.44859d9bc791@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.patch.44859d9bc791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093698205
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "tunits"
> +  ];
> +
> +  meta = {
> +    description = "A fast units and dimensions library with support for static dimensionality checking and protobuffer serialization";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
