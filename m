From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 05 Jul 2025 16:21:20 +0000
Message-ID: <416148.rc2187426486@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2187378516@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2187378516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2187426486
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,590 @@
> [...]
> +      };
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open TCP ports 80 and 443, and UDP port 51820 in the firewall for the Pangolin service(s).
> +        '';
> +      };

Neat trick, TIL :)
