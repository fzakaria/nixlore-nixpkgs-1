From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ente-auth: init
Date: Thu, 03 Jul 2025 06:07:53 +0000
Message-ID: <421940.rc2181933827@nixpkgs.nixlore.dev>
In-Reply-To: <421940.patch.6891728e3437@nixpkgs.nixlore.dev>
References: <421940@nixpkgs.nixlore.dev> <421940.patch.6891728e3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421940#discussion_r2181933827
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ente-auth.nix b/nixos/modules/programs/ente-auth.nix
> @@ -0,0 +1,30 @@
> [...]
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      example = true;
> +      description = ''
> +        Whether to enable Ente Auth
> +      '';
> +    };

There's already a wrapper for such options:
```suggestion
    enable = lib.mkEnableOption "Ente Auth";
```
