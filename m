From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Tue, 23 Apr 2024 05:14:49 +0000
Message-ID: <305286.rc1575650750@nixpkgs.nixlore.dev>
In-Reply-To: <305286.rc1572661079@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.rc1572661079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1575650750
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/devpi-server.nix b/nixos/modules/services/misc/devpi-server.nix
> @@ -0,0 +1,125 @@
> [...]
> +    enable = mkEnableOption (mdDoc "Devpi Server");
> +
> +    package = mkOption {
> +      type = with types; package;
> +      default = pkgs.devpi-server;
> +      defaultText = lib.literalExpression "pkgs.devpi-server";
> +      description = "Which devpi-server package to use.";
> +    };

Didn't know about this, thanks, will use it instead!
