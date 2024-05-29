From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 18:22:53 +0000
Message-ID: <314440.rc1619309008@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1618580573@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1618580573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1619309008
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,523 @@
> [...]
> +          default = [ ];
> +          description = "Extra arguments for `radicle-httpd`";
> +        };
> +      };
> +      node = {
> +        listenAddress = mkOption {
> +          type = types.str;
> +          default = "0.0.0.0";

done
