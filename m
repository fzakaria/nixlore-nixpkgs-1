From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 17:03:12 +0000
Message-ID: <400194.rc2129361716@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129361716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +          managementRoom = mkOption {
> +            type = types.str;
> +            example = "#moderators:example.org";
> +            description = ''
> +              The room ID or alias where moderators can use the bot's functionality.
> +
> +              The bot has no access controls, so anyone in this room can use the bot - secure this room!
> +              Do not enable end-to-end encryption for this room!

```suggestion
              Do not enable end-to-end encryption for this room, unless set up with pantalaimon.
```
