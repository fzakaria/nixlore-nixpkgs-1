From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Wed, 14 Feb 2024 00:18:43 +0000
Message-ID: <264087.rc1488745224@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1486597828@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1486597828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1488745224
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,122 @@
> [...]
> +      default = "info";
> +      description = "Verbosity of logs from the matter-server";
> +    };
> +
> +    extraArgs = mkOption {
> +      type = listOf str;
> +      default = [];
> +      description = "Extra arguments to pass to the matter-server executable. See https://github.com/home-assistant-libs/python-matter-server?tab=readme-ov-file#running-the-development-server for options.";

Done. Thanks for your review!
