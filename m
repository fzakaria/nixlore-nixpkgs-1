From: "chris-kruining" <chris-kruining@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/LANraragi: Add `openFirewall` option
Date: Thu, 14 Aug 2025 06:33:46 +0000
Message-ID: <421882.rc2275617403@nixpkgs.nixlore.dev>
In-Reply-To: <421882.rc2274733892@nixpkgs.nixlore.dev>
References: <421882@nixpkgs.nixlore.dev> <421882.rc2274733892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421882#discussion_r2275617403
X-GitHub-Login: chris-kruining
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
> @@ -22,6 +22,10 @@ in
>          description = "Port for LANraragi's web interface.";
>        };
>  
> +      openFirewall = lib.mkEnableOption "" // {
> +        description = "Open ports in the firewall for the Radarr web interface.";

😲

good catch!
