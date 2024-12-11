From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Wed, 11 Dec 2024 11:51:33 +0000
Message-ID: <358647.rc1880041531@nixpkgs.nixlore.dev>
In-Reply-To: <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1880041531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,133 @@
> [...]
> +        default = 443;
> +        description = "The port on which `fastapi-dls` listens.";
> +      };
> +
> +      dlsAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = cfg.listenAddress;
> +        defaultText = lib.literalExpression "services.fastapi-dls.listenAddress";

Same as below
