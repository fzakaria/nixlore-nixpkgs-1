From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Fri, 13 Sep 2024 02:59:52 +0000
Message-ID: <338928.rc1758104222@nixpkgs.nixlore.dev>
In-Reply-To: <338928.rc1758047620@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.rc1758047620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1758104222
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/turn-rs.nix b/nixos/modules/services/misc/turn-rs.nix
> @@ -0,0 +1,58 @@
> [...]
> +  options.services.turn-rs = {
> +    enable = lib.mkEnableOption "turn-rs server";
> +    package = lib.mkPackageOption pkgs "turn-rs" { };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.str;
> +      description = "Turn-rs server config file";
> +      default = ''

Do you mean https://github.com/NixOS/rfcs/pull/42?
