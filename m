From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 20:18:44 +0000
Message-ID: <411780.rc2112676810@nixpkgs.nixlore.dev>
In-Reply-To: <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112676810
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
> @@ -0,0 +1,180 @@
> [...]
> +      description = "Set version of nufetch package to use.";
> +    };
> +    os = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Enable Neofetch OS information display.";
> +    };
> +    host = mkOption {

Use `mkEnableOption`, with `// { default = true; }` when necessary
