From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Wed, 11 Sep 2024 03:06:07 +0000
Message-ID: <338928.rc1753048683@nixpkgs.nixlore.dev>
In-Reply-To: <338928.rc1753043944@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.rc1753043944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1753048683
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/turn-rs.nix b/nixos/modules/services/misc/turn-rs.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +let
> +  cfg = config.services.turn-rs;
> +  configFile = pkgs.writeText "config.toml" cfg.settings;
> +in
> +{
> +  options.services.turn-rs = {
> +    enable = lib.mkOption {

@kirillrdy Done.
