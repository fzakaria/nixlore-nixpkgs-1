From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 10:47:15 +0000
Message-ID: <355785.rc1842005724@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2435713058@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2435713058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842005724
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,269 @@
> [...]
> +        '';
> +      };
> +
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open the default ports in the firewall for porn-vault.

nit: the "default ports" here may be slightly misleading, it would open whatever `port` is set to, even if it's not the default.
