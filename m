From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Fri, 18 Oct 2024 23:15:04 +0000
Message-ID: <348290.rc1807086463@nixpkgs.nixlore.dev>
In-Reply-To: <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1807086463
X-GitHub-Login: SuperSandro2000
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

We should allow writing that with nixos options
