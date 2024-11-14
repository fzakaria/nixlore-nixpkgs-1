From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Thu, 14 Nov 2024 21:58:32 +0000
Message-ID: <355928.rc1842937578@nixpkgs.nixlore.dev>
In-Reply-To: <355928.patch.39e22be2994a@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev> <355928.patch.39e22be2994a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#discussion_r1842937578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcpd.nix b/nixos/modules/services/networking/mptcpd.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +      enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable the Multipath TCP path management daemon
> +        '';
> +      };

```suggestion
      enable = lib.mkEnableOption "the Multipath TCP path management daemon";
```
