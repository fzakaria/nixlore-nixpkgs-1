From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Sat, 08 Feb 2025 20:01:04 +0000
Message-ID: <378966.rc1947938725@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1938640922@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1938640922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1947938725
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,71 @@
> [...]
> +    };
> +    matrixUser = mkOption {
> +      type = types.str;
> +      description = "Matrix user to use for the bot.";
> +    };
> +    matrixRooms = mkOption {
> +      type = types.str;
> +      description = "Matrix rooms the bot will join.";

This can't be an array, but I've added examples where applicable and a better description here.
