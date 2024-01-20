From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 20 Jan 2024 17:40:01 +0000
Message-ID: <274052.rc1460569600@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441224693@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441224693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1460569600
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +    managementRoom = mkOption {
> +      type = types.str;
> +      default = "#moderators:example.org";
> +      description = lib.mdDoc ''
> +        The room ID where people can use the bot. The bot has no access controls, so
> +        anyone in this room can use the bot - secure your room!
> +        This should be a room alias or room ID - not a matrix.to URL.
> +        Note: `draupnir` is fairly verbose - expect a lot of messages from it.

Worth noting that `verboseLogging` is deprecated
