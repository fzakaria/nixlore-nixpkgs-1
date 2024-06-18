From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Tue, 18 Jun 2024 11:48:33 +0000
Message-ID: <317530.rc1644332416@nixpkgs.nixlore.dev>
In-Reply-To: <317530.rc1644297299@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.rc1644297299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1644332416
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  options.services.flood = {
> +    enable = lib.mkEnableOption "flood";
> +    package = lib.mkPackageOption pkgs "flood" { };
> +    openFirewall = lib.mkEnableOption "" // {
> +      description = "Whether to automatically open the necessary ports in the firewall.";
> +      default = true;
> +    };

Done, also added examples for `port` and `host` and updated the description in `openFirewall` to be more informative.
