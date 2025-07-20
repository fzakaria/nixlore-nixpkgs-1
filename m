From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-tuwunel: init at 1.2.0
Date: Sun, 20 Jul 2025 17:51:14 +0000
Message-ID: <420740.rc2217901528@nixpkgs.nixlore.dev>
In-Reply-To: <420740.rc2217872936@nixpkgs.nixlore.dev>
References: <420740@nixpkgs.nixlore.dev> <420740.rc2217872936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420740#discussion_r2217901528
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -0,0 +1,268 @@
> [...]
> +      description = "Extra Environment variables to pass to the tuwunel server.";
> +      default = { };
> +      example = {
> +        RUST_BACKTRACE = "yes";
> +      };
> +    };
> +
> +    package = lib.mkPackageOption pkgs "matrix-tuwunel" { };

Done.
