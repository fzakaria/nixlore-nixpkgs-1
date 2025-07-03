From: "chris-kruining" <chris-kruining@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/LANraragi: Add `openFirewall` option
Date: Thu, 03 Jul 2025 08:17:52 +0000
Message-ID: <421882.rc2182163635@nixpkgs.nixlore.dev>
In-Reply-To: <421882.rc2182142329@nixpkgs.nixlore.dev>
References: <421882@nixpkgs.nixlore.dev> <421882.rc2182142329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421882#discussion_r2182163635
X-GitHub-Login: chris-kruining
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
> @@ -22,6 +22,12 @@ in
>          description = "Port for LANraragi's web interface.";
>        };
>  
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Open ports in the firewall for the Radarr web interface.";
> +      };

perhaps you than also want to create a PR to update other modules, I copy-pasted this from the radarr module ;)
