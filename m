From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Sun, 17 Mar 2024 22:58:46 +0000
Message-ID: <294923.rc1527634841@nixpkgs.nixlore.dev>
In-Reply-To: <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1527634841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,96 @@
> [...]
> +      ] else [ ];
> +
> +    assertions = [
> +      # Not strictly required but probably a good assertion to have
> +      {
> +        assertion = cfg.clean.enable -> cfg.enable;
> +        message = "programs.nh.clean.enable requires programs.nh.enable";
> +      }

Why not set this option to true?
