From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 02:27:32 +0000
Message-ID: <307808.rc1589857740@nixpkgs.nixlore.dev>
In-Reply-To: <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589857740
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,91 @@
> [...]
> +    };
> +
> +    enable = mkEnableOption "Quickwit search engine";
> +
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Environment file to pass to the systemd service.";

Expands docs the same way other `environmentFile` options do
