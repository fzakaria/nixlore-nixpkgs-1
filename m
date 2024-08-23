From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cync_lights: init at 1.0.1
Date: Fri, 23 Aug 2024 16:42:44 +0000
Message-ID: <336816.rc1729244363@nixpkgs.nixlore.dev>
In-Reply-To: <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
References: <336816@nixpkgs.nixlore.dev> <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336816#discussion_r1729244363
X-GitHub-Login: ndarwincorn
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

Annoying diff here is from `nixfmt` so I left the changes, but I can unformat the file and just commit the relevant change on line 14 if preferred.
