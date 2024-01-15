From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:36:54 +0000
Message-ID: <264087.rc1452756788@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375407311@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375407311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452756788
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +      defaultText = "5580";
> +      description = "Port to expose the matter-server service on.";
> +    };
> +
> +    vendorId = mkOption {
> +      type = types.ints.u16;
> +      default = 4939; # Home Assistant
> +      defaultText = "4939 (Home Assistant)";

Done.
