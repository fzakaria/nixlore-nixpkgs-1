From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 03 May 2024 08:22:16 +0000
Message-ID: <279011.rc1588896580@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1557570667@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1557570667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1588896580
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +      example = "::";
> +      description = lib.mdDoc ''
> +        The address (IPv4, IPv6 or DNS) for the gancio server to listen on.
> +      '';
> +    };
> +
> +    listenPort = lib.mkOption {
> +      type = lib.types.int;

right, missed them (github ui hidding part of the conversions did not help).
pushing remaining fixes.
