From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:36:47 +0000
Message-ID: <264087.rc1452756734@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375407141@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375407141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452756734
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +      defaultText = literalExpression "pkgs.python-matter-server";
> +      description = "Package containing the matter-server executable.";
> +    };
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 5580;
> +      defaultText = "5580";

Thanks for the suggestion! TIL.
