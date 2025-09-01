From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 01 Sep 2025 14:48:49 +0000
Message-ID: <348655.rc2314157383@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2314090159@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2314090159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2314157383
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +      configDir = mkOption {
> +        type = path;
> +        default = "/var/lib/ersatztv";
> +        description = ''
> +          Directory containing the server configuration files and SQLite Database file
> +        '';
> +      };

So what exactly are you recommending I change @ambroisie? A single configuration option and just specify the two needed environment variables based on that? I'm not sure it makes sense to add a forced structure like that when the package itself doesn't have that requirement.
