From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 27 Jul 2025 19:39:01 +0000
Message-ID: <424188.rc2234111488@nixpkgs.nixlore.dev>
In-Reply-To: <424188.rc2234104572@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.rc2234104572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2234111488
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,170 @@
> [...]
> +    environment = mkOption {
> +      type = attrsOf (either int str);
> +      default = { };
> +      description = ''
> +        Environment variables passed to the service. Any config option name prefixed with RUSTICAL_ takes priority over the one in the configuration file.
> +      '';
> +      example = {
> +        RUSTICAL_DATA_STORE__TOML__PATH = "asd";

I was just copying from Rustical's docs but I can come up with something better.
