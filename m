From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Wed, 21 Aug 2024 00:55:15 +0000
Message-ID: <335653.rc1724145680@nixpkgs.nixlore.dev>
In-Reply-To: <335653.rc1722451750@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.rc1722451750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1724145680
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,94 @@
> [...]
> +        default = "lubelogger";
> +        type = types.str;
> +      };
> +
> +      port = mkOption {
> +        description = "The TCP port Lubelogger will listen on.";
> +        default = 5000;
> +        readOnly = true; # Lubelogger does not allow you to configure the port it runs on

can confirm this works, at least on aarch64-darwin
