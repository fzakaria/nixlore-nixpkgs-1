From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 10:20:44 +0000
Message-ID: <348655.rc2533510439@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2533468345@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2533468345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2533510439
X-GitHub-Login: ambroisie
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

Unfortunately upstream does not document their environment variables very well. This should be brought up as an issue with them and not hold up merging this module IMO.
