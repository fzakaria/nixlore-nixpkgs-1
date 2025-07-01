From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Tue, 01 Jul 2025 18:29:02 +0000
Message-ID: <418452.rc2178297580@nixpkgs.nixlore.dev>
In-Reply-To: <418452.rc2178143198@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.rc2178143198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2178297580
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,139 @@
> [...]
> +          Specific IPv4 address to listen to.
> +        '';
> +      };
> +
> +      listenAddressIPv6 = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        example = true;

I'll fix it.
