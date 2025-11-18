From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Tue, 18 Nov 2025 01:22:39 +0000
Message-ID: <348655.rc2536008643@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2533468345@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2533468345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2536008643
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

Done. I didn't do it exactly how you had, but I think it still gets what you were trying to have
