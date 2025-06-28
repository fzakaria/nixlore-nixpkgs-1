From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 15:24:23 +0000
Message-ID: <416148.rc2173345358@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172116842@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172116842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173345358
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        description = ''
> +          Whether to open ports 80, 443, and 51820 in the firewall for the Pangolin service(s).
> +        '';
> +      };
> +
> +      baseDomain = lib.mkOption {
> +        type = lib.types.str;
> +        default = "example.com";

dont know how this one got by me, very good catch :)
