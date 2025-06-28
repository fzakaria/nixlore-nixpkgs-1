From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 18:24:51 +0000
Message-ID: <416148.rc2173481499@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172160550@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172160550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173481499
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +          USERS_SERVERADMIN_EMAIL=mysecretemail
> +          USERS_SERVERADMIN_PASSWORD=mysecretpassword
> +        '';
> +        example = "/etc/nixos/secrets/pangolin.env";
> +      };
> +      gerbilEnvironmentFile = lib.mkOption {
> +        type = lib.types.path;
> +        default = "/dev/null";

:( my beautiful map
