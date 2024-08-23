From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cync_lights: init at 1.0.1
Date: Fri, 23 Aug 2024 17:51:13 +0000
Message-ID: <336816.rc1729326958@nixpkgs.nixlore.dev>
In-Reply-To: <336816.rc1729244363@nixpkgs.nixlore.dev>
References: <336816@nixpkgs.nixlore.dev> <336816.rc1729244363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336816#discussion_r1729326958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
> @@ -1,78 +1,79 @@
> [...]
> +  xiaomi_gateway3 = callPackage ./xiaomi_gateway3 { };
>  
> -  xiaomi_miot = callPackage ./xiaomi_miot {};
> +  xiaomi_miot = callPackage ./xiaomi_miot { };
>  
> -  yassi = callPackage ./yassi {};
> +  yassi = callPackage ./yassi { };
>  }

Yes, please only relevant changes.
