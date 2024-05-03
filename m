From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Fri, 03 May 2024 23:26:07 +0000
Message-ID: <307808.rc1589804441@nixpkgs.nixlore.dev>
In-Reply-To: <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589804441
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,74 @@
> [...]
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Environment file to pass to the systemd service.";
> +    };
> +
> +    settings = mkOption {
> +      description = "Quickwit settings.";

Would be good to link what can be configured here, probably https://quickwit.io/docs/configuration/node-config ?
