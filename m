From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 05 Aug 2024 16:53:14 +0000
Message-ID: <264454.rc1704397332@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1704397332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,126 @@
> [...]
> +        The devmode makes the Portmaster UI available at `127.0.0.1:817`.
> +      '';
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "portmaster";
> +      example = "yourUser";

Just omit the example if it is so constructed.
