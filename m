From: "jhollowe" <jhollowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Tue, 15 Oct 2024 04:51:35 +0000
Message-ID: <348655.rc1800451987@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r1800451987
X-GitHub-Login: jhollowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +        type = path;
> +        default = "/var/lib/ersatztv";
> +        description = ''
> +          Directory containing the server configuration files and SQLite Database file
> +        '';
> +      };
> +
> +      baseUrl = mkOption {

does this need to be in the nix config or can it be in the etv config dir file(s)?
