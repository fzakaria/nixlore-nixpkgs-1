From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Sun, 01 Dec 2024 18:35:04 +0000
Message-ID: <348290.rc1864978394@nixpkgs.nixlore.dev>
In-Reply-To: <348290.rc1807086463@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.rc1807086463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1864978394
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    package = mkPackageOption pkgs "godns" { };
> +
> +    configPath = mkOption {
> +      type = types.path;
> +      description = "Path to the configuration file for godns.";
> +      example = "/etc/godns/config.json";
> +    };

See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#detailed-design
