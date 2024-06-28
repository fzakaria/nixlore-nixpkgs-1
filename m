From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Fri, 28 Jun 2024 07:23:53 +0000
Message-ID: <308720.rc1658275809@nixpkgs.nixlore.dev>
In-Reply-To: <308720.rc1642934124@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.rc1642934124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1658275809
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
> @@ -0,0 +1,124 @@
> [...]
> +    enable = lib.mkEnableOption "PixivFE, a privacy respecting frontend for Pixiv";
> +
> +    package = lib.mkPackageOption pkgs "pixivfe" { };
> +
> +    openFirewall = lib.mkEnableOption "open ports in the firewall needed for the daemon to function";
> +
> +    settings = lib.mkOption {
> +      type = lib.types.nullOr (lib.types.attrsOf lib.types.anything);

This is passed as environment variables, what format should I use?
