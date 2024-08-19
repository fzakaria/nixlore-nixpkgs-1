From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Mon, 19 Aug 2024 20:38:41 +0000
Message-ID: <335653.rc1722323302@nixpkgs.nixlore.dev>
In-Reply-To: <335653.rc1722313680@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.rc1722313680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1722323302
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,94 @@
> [...]
> +        default = 5000;
> +        readOnly = true; # Lubelogger does not allow you to configure the port it runs on
> +        type = types.port;
> +      };
> +
> +      user = mkOption {
> +        description = "User account under which Lubelogger runs.";
> +        default = "audiobookshelf";

yes it should be. thought i caught them all but i guess i missed one
