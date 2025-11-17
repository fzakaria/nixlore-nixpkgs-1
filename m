From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 14:44:50 +0000
Message-ID: <348655.rc2534370215@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2533468345@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2533468345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2534370215
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,114 @@
> [...]
> +        type = path;
> +        default = "/var/lib/ersatztv";
> +        description = ''
> +          State directory for ErsatzTV
> +        '';
> +      };
> +
> +      baseUrl = mkOption {

Ah, thanks for finding that ENV var for the port, I think the port was only changable in a config file when I first started looking at making this module a while ago. This seems like a good option, I'll play around with this when I get a chance, hopefully later today.
